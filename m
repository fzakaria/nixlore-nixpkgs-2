From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvicorn: 0.17.5 -> 0.17.6
Date: Fri, 27 May 2022 18:12:53 +0000
Message-ID: <174783.c1139908608@nixpkgs.nixlore.dev>
In-Reply-To: <174783@nixpkgs.nixlore.dev>
References: <174783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174783#issuecomment-1139908608
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like so?
```nix
{ lib
, stdenv
, home-assistant
}:

stdenv.mkDerivation {
  pname = "home-assistant-component-tests";
  inherit (home-assistant) version;

  dontUnpack = true;
  dontBuild = true;

  buildInputs = lib.filter
    (test: !test.meta.broken or true)
    (lib.attrValues home-assistant.tests.components);

  installPhase = ''
    mkdir -p $out
  '';
}
```
Disadvantages:
* need to download all tests
* need to allow unfree packages
* breaks if a single test breaks

cc @mweinelt
