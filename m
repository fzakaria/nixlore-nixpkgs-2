From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: fix grub-kbdcomp
Date: Wed, 17 Feb 2021 19:44:32 +0000
Message-ID: <100078.c780805487@nixpkgs.nixlore.dev>
In-Reply-To: <100078@nixpkgs.nixlore.dev>
References: <100078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100078#issuecomment-780805487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 100078` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package blacklisted:

- tests.nixos-functions.nixosTest-test

6 packages built:

- grub2 (grub2_full ,grub2_light)
- grub2_efi
- grub2_pvgrub_image
- grub2_xen
- os-prober
- woeusb

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

grub2_efi:

A likely typo in `grubTarget` argument was found, did you mean `distTarget`?

Near pkgs/tools/misc/grub/2.0x.nix:108:3:
```
    |
108 |   grubTarget = if efiSupport
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/grub/2.0x.nix:122:3:
```
    |
122 |   meta = with lib; {
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/grub/2.0x.nix:66:3:
```
   |
66 |   buildInputs = [ ncurses libusb-compat-0_1 freetype gettext lvm2 fuse libtool ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/grub/2.0x.nix:55:5:
```
   |
55 |     ./fix-bash-completion.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

grub2:

A likely typo in `grubTarget` argument was found, did you mean `distTarget`?

Near pkgs/tools/misc/grub/2.0x.nix:108:3:
```
    |
108 |   grubTarget = if efiSupport
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/grub/2.0x.nix:122:3:
```
    |
122 |   meta = with lib; {
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/grub/2.0x.nix:66:3:
```
   |
66 |   buildInputs = [ ncurses libusb-compat-0_1 freetype gettext lvm2 fuse libtool ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/grub/2.0x.nix:55:5:
```
   |
55 |     ./fix-bash-completion.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

grub2_pvgrub_image:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/grub/pvgrub_image/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/tools/misc/grub/pvgrub_image/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

grub2_xen:

A likely typo in `grubTarget` argument was found, did you mean `distTarget`?

Near pkgs/tools/misc/grub/2.0x.nix:108:3:
```
    |
108 |   grubTarget = if efiSupport
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/grub/2.0x.nix:122:3:
```
    |
122 |   meta = with lib; {
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/grub/2.0x.nix:66:3:
```
   |
66 |   buildInputs = [ ncurses libusb-compat-0_1 freetype gettext lvm2 fuse libtool ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/grub/2.0x.nix:55:5:
```
   |
55 |     ./fix-bash-completion.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

os-prober:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/05efi'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/05efi'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/efi/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/efi/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/efi/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/efi/10elilo'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/efi/10elilo'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/efi/10elilo'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/30utility'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/30utility'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/30utility'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/83haiku'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/83haiku'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/83haiku'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/20macosx'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/20macosx'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/20macosx'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/70hurd'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/70hurd'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/70hurd'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/10freedos'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/10freedos'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/10freedos'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/80minix'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/80minix'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/80minix'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/40lsb'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/40lsb'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/40lsb'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/90solaris'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/90solaris'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/90solaris'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/10qnx'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/10qnx'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/10qnx'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/90linux-distro'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/90linux-distro'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/mounted/90linux-distro'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/50mounted-tests'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/50mounted-tests'
substituteStream(): WARNING: pattern '/usr/share/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/init/10filesystems'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/init/10filesystems'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/init/10filesystems'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/os-probes/init/10filesystems'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/50mounted-tests'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/50mounted-tests'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/mounted/40grub2'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/mounted/40grub2'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/mounted/40grub2'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/mounted/90fallback'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/mounted/90fallback'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/mounted/90fallback'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/mounted/50lilo'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/mounted/50lilo'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/mounted/50lilo'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/mounted/40grub'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/mounted/40grub'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/lib/linux-boot-probes/mounted/40grub'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/bin/os-prober'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/bin/os-prober'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/bin/linux-boot-prober'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/bin/linux-boot-prober'
substituteStream(): WARNING: pattern '/usr/share/os-prober/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/share/common.sh'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/share/common.sh'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/70q22frd5xm9kj4myasmscprmfizisxq-os-prober-1.78/share/common.sh'
```
Please check the offending substituteInPlace for typos or changes in source.

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/os-prober/default.nix:24:3:
```
   |
24 |   buildInputs = [ makeWrapper ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/os-prober/default.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

tests.nixos-functions.nixosTest-test:

Package does not have a maintainer. Consider adding yourself?

Near nixos/lib/testing-python.nix:64:7:
```
   |
64 |       buildCommand =
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near nixos/lib/testing-python.nix:64:7:
```
   |
64 |       buildCommand =
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

woeusb:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/woeusb/default.nix:56:5:
```
   |
56 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/woeusb/default.nix:16:15:
```
   |
16 |   patches = [ ./remove-workaround.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
