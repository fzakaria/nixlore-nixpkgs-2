From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumgizmo: 0.9.18.1 -> 0.9.19
Date: Fri, 09 Apr 2021 20:44:40 +0000
Message-ID: <118929.c816961677@nixpkgs.nixlore.dev>
In-Reply-To: <118929@nixpkgs.nixlore.dev>
References: <118929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118929#issuecomment-816961677
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118929` at 48242b1c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- drumgizmo <https://gist.github.com/be0c0087f6f0c1db033521b3fd6b5d6c>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118929` at 47398e74 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- drumgizmo

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/drumgizmo/default.nix:24:5:
```
   |
24 |     license = licenses.lgpl3;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/drumgizmo/default.nix:16:3:
```
   |
16 |   buildInputs = [
   |   ^
```
