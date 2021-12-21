From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pomerium: 0.14.7 -> 0.15.7
Date: Tue, 21 Dec 2021 21:34:45 +0000
Message-ID: <138359.c999108915@nixpkgs.nixlore.dev>
In-Reply-To: <138359@nixpkgs.nixlore.dev>
References: <138359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138359#issuecomment-999108915
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build.nix contains
```nix
{ pkgs ? import ./nixpkgs { system = "x86_64-linux"; } }:
with pkgs;
let
  paths = [
        envoy
        gn1924
        pomerium
  ];
  env = buildEnv {
    name = "env";
    inherit paths;
    ignoreCollisions = true;
  };
in stdenv.mkDerivation rec {
  name = "review-shell";
  preferLocalBuild = true;
  allowSubstitutes = false;
  buildInputs = if builtins.length paths > 50 then [ env ] else paths;
  unpackPhase = ":";
  installPhase = "touch $out";
}
```
