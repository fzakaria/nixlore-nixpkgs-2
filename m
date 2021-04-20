From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] iso-image: Fix GRUB graphical menu on AArch64
Date: Tue, 20 Apr 2021 22:50:46 +0000
Message-ID: <119974.c823648615@nixpkgs.nixlore.dev>
In-Reply-To: <119974@nixpkgs.nixlore.dev>
References: <119974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119974#issuecomment-823648615
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119974` at f63fcccc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- grub2_pvgrub_image <https://gist.github.com/490f5a97a7f187b8b9afcb56de8dd31e>
- grub2_xen <https://gist.github.com/f5fc2337ea7013f099d8a4f39b790e8f>

  3 packages built successfully:

- grub2 (grub2_full ,grub2_light)
- grub2_efi
- woeusb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119974` at f63fcccc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- grub2 (grub2_full ,grub2_light)
- grub2_efi
- grub2_pvgrub_image
- grub2_xen
- os-prober
- woeusb

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/grub/2.0x.nix:144:3:
```
    |
144 |   meta = with lib; {
    |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/grub/2.0x.nix:75:3:
```
   |
75 |   buildInputs = [ ncurses libusb-compat-0_1 freetype lvm2 fuse libtool ]
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/grub/2.0x.nix:58:5:
```
   |
58 |     ./fix-bash-completion.patch
   |     ^
```
