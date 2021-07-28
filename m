From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] grub2: 2.06-rc1 -> 2.06
Date: Wed, 28 Jul 2021 09:00:57 +0000
Message-ID: <131729.c888140481@nixpkgs.nixlore.dev>
In-Reply-To: <131729@nixpkgs.nixlore.dev>
References: <131729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131729#issuecomment-888140481
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131729` at c6cfc623 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- grub2_pvgrub_image <https://gist.github.com/70af4ac80f19b3a52c702a9b6b7ac0d7>
- grub2_xen <https://gist.github.com/c8f0eeab2d4ba865d261bdd27ccafff4>

  3 packages built successfully:

- grub2 (grub2_full ,grub2_light)
- grub2_efi
- woeusb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131729` at c6cfc623 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- grub2 (grub2_full ,grub2_light)
- grub2_efi
- grub2_pvgrub_image
- grub2_xen
- os-prober
- tests.trivial
- woeusb

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/grub/2.0x.nix:79:3:
```
   |
79 |   buildInputs = [ ncurses libusb-compat-0_1 freetype lvm2 fuse libtool ]
   |   ^
```
- warning: unused-argument

Unused argument: `pkgsBuildBuild`.
Near pkgs/tools/misc/grub/2.0x.nix:5:3:
```
  |
5 | , pkgsBuildBuild
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/grub/2.0x.nix:61:5:
```
   |
61 |     ./fix-bash-completion.patch
   |     ^
```
