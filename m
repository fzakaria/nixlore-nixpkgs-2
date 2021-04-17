From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "grub2: Properly disable zfs by default"
Date: Sat, 17 Apr 2021 13:47:24 +0000
Message-ID: <119708.c821825216@nixpkgs.nixlore.dev>
In-Reply-To: <119708@nixpkgs.nixlore.dev>
References: <119708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119708#issuecomment-821825216
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119708` at 76f067ed run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- grub2 (grub2_full)
- grub2_efi
- grub2_pvgrub_image
- grub2_xen
- os-prober

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/grub/2.0x.nix:68:3:
```
   |
68 |   buildInputs = [ ncurses libusb-compat-0_1 freetype lvm2 fuse libtool ]
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/grub/2.0x.nix:57:5:
```
   |
57 |     ./fix-bash-completion.patch
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/grub/2.0x.nix:137:3:
```
    |
137 |   meta = with lib; {
    |   ^
```
--------

Result of `nixpkgs-review pr 119708` at 76f067ed run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- grub2_pvgrub_image <https://gist.github.com/686de480946fbcdd3b570dc2fceb06fe>
- grub2_xen <https://gist.github.com/8ce295f4a1780eeb78259fd0c5a17e25>

  2 packages built successfully:

- grub2 (grub2_full)
- grub2_efi

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
