From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkgmap: 4601 -> 4604
Date: Mon, 01 Mar 2021 16:19:39 +0000
Message-ID: <114762.c788077479@nixpkgs.nixlore.dev>
In-Reply-To: <114762@nixpkgs.nixlore.dev>
References: <114762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114762#issuecomment-788077479
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114762` at 9b177cfd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mkgmap <https://gist.github.com/aa9d5827a78d35e694b4f848828d4b1a>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/mkgmap/default.nix:54:3:
```
   |
54 |   buildPhase = "ant";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/misc/mkgmap/default.nix:58:3:
```
   |
58 |   checkPhase = "ant test";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/mkgmap/default.nix:60:3:
```
   |
60 |   installPhase = ''
   |   ^
```
