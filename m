From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: build PVH variant of Grub2 for Xen
Date: Sun, 02 May 2021 14:47:26 +0000
Message-ID: <121514.c830820748@nixpkgs.nixlore.dev>
In-Reply-To: <121514@nixpkgs.nixlore.dev>
References: <121514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121514#issuecomment-830820748
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121514` at 718005e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- grub2_pvhgrub_image <https://gist.github.com/327162c41ad284b50017f692bf6c2f7a>
- grub2_xen_pvh <https://gist.github.com/02544d4ca855ae0729aa9f1e9af4f06b>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121514` at 718005e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- grub2_pvhgrub_image
- grub2_xen_pvh

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/grub/2.0x.nix:65:5:
```
   |
65 |     ./fix-bash-completion.patch
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/tools/misc/grub/pvhgrub_image/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/grub/pvhgrub_image/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/grub/2.0x.nix:77:3:
```
   |
77 |   buildInputs = [ ncurses libusb-compat-0_1 freetype lvm2 fuse libtool ]
   |   ^
```
