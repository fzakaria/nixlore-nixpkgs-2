From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivex: 1.3.19 -> 1.3.20
Date: Wed, 05 May 2021 18:04:29 +0000
Message-ID: <121818.c832897253@nixpkgs.nixlore.dev>
In-Reply-To: <121818@nixpkgs.nixlore.dev>
References: <121818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121818#issuecomment-832897253
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121818` at 439325a5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- hivex
- libguestfs
- python38Packages.guestfs
- python39Packages.guestfs
- vagrant

--------

Result of `nixpkgs-review pr 121818` at 439325a5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- hivex
- libguestfs
- python38Packages.guestfs
- python39Packages.guestfs
- vagrant

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/hivex/default.nix:16:3:
```
   |
16 |   buildInputs = [
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/hivex/default.nix:13:15:
```
   |
13 |   patches = [ ./hivex-syms.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/hivex/default.nix:33:5:
```
   |
33 |     license = licenses.lgpl2;
   |     ^
```
