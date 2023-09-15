From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage fails to build piston
Date: Fri, 15 Sep 2023 00:28:14 +0000
Message-ID: <245849.c1720322064@nixpkgs.nixlore.dev>
In-Reply-To: <245849@nixpkgs.nixlore.dev>
References: <245849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245849#issuecomment-1720322064
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, _so_, this was hell. The following derivation builds with #243458 and #255203:

```nix
{ lib
, buildNpmPackage
, fetchFromGitHub
, python3
}:

buildNpmPackage {
  pname = "piston-api";
  version = "unstable-2023-08-08";

  src = fetchFromGitHub {
    owner = "engineer-man";
    repo = "piston";
    rev = "b9adb6f854d496da12e5591a356455e5b2aed573";
    sha256 = "sha256-9wwXWOmwoaTXOSvGcDpy788XkM+pSmgd7mOAe8OXfsk=";
  };
  sourceRoot = "source/api";

  npmDepsHash = "sha256-XHSPNju/rLJWZASzPHWgY3Egzp3ysEMgeTQRAZpqsAY=";

  forceGitDeps = true;
  makeCacheWritable = true;

  dontNpmBuild = true;
  dontNpmPrune = true;

  nativeBuildInputs = [ python3 ];

  meta = {
    description = "A high performance general purpose code execution engine.";
    homepage = "https://github.com/engineer-man/piston";
    license = lib.licenses.mit;
    # maintainers = with lib.maintainers; [ marie ];
  };
}
```
