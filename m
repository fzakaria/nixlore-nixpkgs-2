From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: Packaging the Flutter engine
Date: Thu, 17 Nov 2022 01:25:28 +0000
Message-ID: <201574.c1317923158@nixpkgs.nixlore.dev>
In-Reply-To: <201574@nixpkgs.nixlore.dev>
References: <201574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201574#issuecomment-1317923158
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm running into issues with Google's `gclient` syncing tool. It's configured to use SSH remotes, but GitHub do not allow anonymous SSH clones.~~

~~Does anyone know of a way to work around this problem?~~

Turns out it's just the example `.gclient` file that uses SSH, the Flutter repos all use HTTPS. HTTPS URLs work as long as `cacert` is available (https://github.com/NixOS/nixpkgs/issues/64212#issuecomment-1244404378).

What I have so far
```nix
{ stdenv
, lib
, fetchgit
, fetchFromGitHub
, writeText
, writeShellScriptBin
, python310
, git
, openssh
}:
let
  depot_tools = fetchgit {
    url = "https://chromium.googlesource.com/chromium/tools/depot_tools.git";
    rev = "25cf78395cd77e11b13c1bd26124e0a586c19166";
    sha256 = "sha256-Qn0rqX2+wYpbyfwYzeaFsbsLvuGV6+S9GWrH3EqaHmU=";
  };
  gclient = writeShellScriptBin "gclient" ''
    ${python310.withPackages (py: with py; [ google-auth-httplib2 ])}/bin/python ${depot_tools}/gclient.py "$@"
  '';
  ssh = writeShellScriptBin "ssh" ''
    if [ ! -f id_rsa ]; then
      ${openssh}/bin/ssh-keygen -t rsa -N "" -f id_rsa > /dev/null
    fi
    ${openssh}/bin/ssh -i id_rsa.pub -o StrictHostKeyChecking=no "$@"
  '';

  src = stdenv.mkDerivation rec {
    pname = "flutter-engine-sources";
    version = "857bd6b74c5eb56151bfafe91e7fa6a82b6fee25";

    nativeBuildInputs = [ gclient git ssh ];

    unpackPhase = ''
      runHook preUnpack

      mkdir engine && cd engine
      ln -s ${
        writeText ".gclient" ''
          solutions = [
            {
              "managed": False,
              "name": "src/flutter",
              "url": "git@github.com:flutter/engine.git@${version}",
              "custom_deps": {},
              "deps_file": "DEPS",
              "safesync_url": "",
            },
          ]
        ''
      } .gclient
      gclient sync

      runHook postUnpack
    '';

    outputHashAlgo = "sha256";
    outputHash = lib.fakeSha256;
  };
in
stdenv.mkDerivation {
  pname = "flutter-engine";
  inherit (src) version;

  inherit src;
}
```
