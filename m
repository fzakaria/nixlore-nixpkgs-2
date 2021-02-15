From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: Add patch for db_key_base length bug, fix descriptions
Date: Mon, 15 Feb 2021 13:57:48 +0000
Message-ID: <113201.c779240278@nixpkgs.nixlore.dev>
In-Reply-To: <113201@nixpkgs.nixlore.dev>
References: <113201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113201#issuecomment-779240278
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113201` at 69f51090 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gitlab <https://gist.github.com/7a3374fce5512ab02d7f9f8c920771d9>
- gitlab-ee <https://gist.github.com/d126cd6c36567562374d5f6078dbeb30>

  5 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/default.nix:122:5:
```
    |
122 |     ./remove-hardcoded-locations.patch
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/default.nix:28:23:
```
   |
28 |           patches = [ ./fix-grpc-ar.patch ];
   |                       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/version-management/gitlab/default.nix:155:3:
```
    |
155 |   buildPhase = ''
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/gitlab/default.nix:161:3:
```
    |
161 |   installPhase = ''
    |   ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/applications/version-management/gitlab/default.nix:1:16:
```
  |
1 | { stdenv, lib, fetchurl, fetchFromGitLab, bundlerEnv
  |                ^
```
