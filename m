From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: fix cross-compilation
Date: Tue, 16 Feb 2021 00:21:16 +0000
Message-ID: <113242.c779506446@nixpkgs.nixlore.dev>
In-Reply-To: <113242@nixpkgs.nixlore.dev>
References: <113242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113242#issuecomment-779506446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113242` at 1e54261f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- uwsgi <https://gist.github.com/c989d67ff42435891664c791d51a7c62>

  7 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/uwsgi/default.nix:70:9:
```
   |
70 |         ./no-ext-session-php_session.h-on-NixOS.patch
   |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/uwsgi/default.nix:71:9:
```
   |
71 |         ./additional-php-ldflags.patch
   |         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/uwsgi/default.nix:116:3:
```
    |
116 |   buildPhase = ''
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/servers/uwsgi/default.nix:101:3:
```
    |
101 |   configurePhase = ''
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/uwsgi/default.nix:122:3:
```
    |
122 |   installPhase = ''
    |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/uwsgi/default.nix:130:5:
```
    |
130 |     license = licenses.gpl2;
    |     ^
```
- warning: unused-argument

Unused argument: `libmysqlclient`.
Near pkgs/servers/uwsgi/default.nix:8:14:
```
  |
8 | , ruby, php, libmysqlclient
  |              ^
```
