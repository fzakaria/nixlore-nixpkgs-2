From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wget2: init at 1.99.2
Date: Wed, 17 Feb 2021 12:47:12 +0000
Message-ID: <113079.c780533001@nixpkgs.nixlore.dev>
In-Reply-To: <113079@nixpkgs.nixlore.dev>
References: <113079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113079#issuecomment-780533001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113079` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

19 packages built:

- gnu-pw-mgr
- gnulib
- grub2 (grub2_light)
- grub2_efi
- grub2_pvgrub_image
- grub2_xen
- lbzip2
- libhsts
- lua51Packages.lrexlib-gnu
- lua52Packages.lrexlib-gnu
- lua53Packages.lrexlib-gnu
- luajitPackages.lrexlib-gnu
- os-prober
- safeeyes
- super-productivity
- surf-display
- wget2
- winusb (woeusb)
- xprintidle-ng

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gnulib:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/gnulib/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/gnulib/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

grub2_efi:

A likely typo in `grubTarget` argument was found, did you mean `distTarget`?

Near pkgs/tools/misc/grub/2.0x.nix:99:3:
```
   |
99 |   grubTarget = if efiSupport
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/grub/2.0x.nix:113:3:
```
    |
113 |   meta = with lib; {
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/grub/2.0x.nix:57:3:
```
   |
57 |   buildInputs = [ ncurses libusb-compat-0_1 freetype gettext lvm2 fuse libtool ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/grub/2.0x.nix:53:5:
```
   |
53 |     ./fix-bash-completion.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

grub2:

A likely typo in `grubTarget` argument was found, did you mean `distTarget`?

Near pkgs/tools/misc/grub/2.0x.nix:99:3:
```
   |
99 |   grubTarget = if efiSupport
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/grub/2.0x.nix:113:3:
```
    |
113 |   meta = with lib; {
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/grub/2.0x.nix:57:3:
```
   |
57 |   buildInputs = [ ncurses libusb-compat-0_1 freetype gettext lvm2 fuse libtool ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/grub/2.0x.nix:53:5:
```
   |
53 |     ./fix-bash-completion.patch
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

Near pkgs/tools/misc/grub/2.0x.nix:99:3:
```
   |
99 |   grubTarget = if efiSupport
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/grub/2.0x.nix:113:3:
```
    |
113 |   meta = with lib; {
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/grub/2.0x.nix:57:3:
```
   |
57 |   buildInputs = [ ncurses libusb-compat-0_1 freetype gettext lvm2 fuse libtool ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/grub/2.0x.nix:53:5:
```
   |
53 |     ./fix-bash-completion.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

lbzip2:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/compression/lbzip2/default.nix:24:5:
```
   |
24 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/compression/lbzip2/default.nix:14:3:
```
   |
14 |   buildInputs = [ gnulib perl ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

lua51Packages.lrexlib-gnu:

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:699:14:
```
    |
699 |     url    = mirror://luarocks/lua-resty-http-0.15-0.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:716:14:
```
    |
716 |     url    = mirror://luarocks/lua-resty-jwt-0.2.2-0.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:733:14:
```
    |
733 |     url    = mirror://luarocks/lua-resty-openidc-1.7.2-1.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:750:14:
```
    |
750 |     url    = mirror://luarocks/lua-resty-session-3.6-1.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:1484:14:
```
     |
1484 |     url    = mirror://luarocks/readline-2.6-0.src.rock;
     |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
Unused argument: `pkgs`.
Near pkgs/development/lua-modules/generated-packages.nix:8:34:
```
  |
8 | { self, lib, fetchurl, fetchgit, pkgs, ... } @ args:
  |                                  ^
```
lua52Packages.lrexlib-gnu:

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:699:14:
```
    |
699 |     url    = mirror://luarocks/lua-resty-http-0.15-0.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:716:14:
```
    |
716 |     url    = mirror://luarocks/lua-resty-jwt-0.2.2-0.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:733:14:
```
    |
733 |     url    = mirror://luarocks/lua-resty-openidc-1.7.2-1.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:750:14:
```
    |
750 |     url    = mirror://luarocks/lua-resty-session-3.6-1.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:1484:14:
```
     |
1484 |     url    = mirror://luarocks/readline-2.6-0.src.rock;
     |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
Unused argument: `pkgs`.
Near pkgs/development/lua-modules/generated-packages.nix:8:34:
```
  |
8 | { self, lib, fetchurl, fetchgit, pkgs, ... } @ args:
  |                                  ^
```
lua53Packages.lrexlib-gnu:

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:699:14:
```
    |
699 |     url    = mirror://luarocks/lua-resty-http-0.15-0.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:716:14:
```
    |
716 |     url    = mirror://luarocks/lua-resty-jwt-0.2.2-0.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:733:14:
```
    |
733 |     url    = mirror://luarocks/lua-resty-openidc-1.7.2-1.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:750:14:
```
    |
750 |     url    = mirror://luarocks/lua-resty-session-3.6-1.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:1484:14:
```
     |
1484 |     url    = mirror://luarocks/readline-2.6-0.src.rock;
     |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
Unused argument: `pkgs`.
Near pkgs/development/lua-modules/generated-packages.nix:8:34:
```
  |
8 | { self, lib, fetchurl, fetchgit, pkgs, ... } @ args:
  |                                  ^
```
luajitPackages.lrexlib-gnu:

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:699:14:
```
    |
699 |     url    = mirror://luarocks/lua-resty-http-0.15-0.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:716:14:
```
    |
716 |     url    = mirror://luarocks/lua-resty-jwt-0.2.2-0.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:733:14:
```
    |
733 |     url    = mirror://luarocks/lua-resty-openidc-1.7.2-1.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:750:14:
```
    |
750 |     url    = mirror://luarocks/lua-resty-session-3.6-1.src.rock;
    |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:1484:14:
```
     |
1484 |     url    = mirror://luarocks/readline-2.6-0.src.rock;
     |              ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
Unused argument: `pkgs`.
Near pkgs/development/lua-modules/generated-packages.nix:8:34:
```
  |
8 | { self, lib, fetchurl, fetchgit, pkgs, ... } @ args:
  |                                  ^
```
os-prober:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/50mounted-tests'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/50mounted-tests'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/mounted/40grub2'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/mounted/40grub2'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/mounted/40grub2'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/mounted/90fallback'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/mounted/90fallback'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/mounted/90fallback'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/mounted/50lilo'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/mounted/50lilo'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/mounted/50lilo'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/mounted/40grub'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/mounted/40grub'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/linux-boot-probes/mounted/40grub'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/20macosx'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/20macosx'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/20macosx'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/90linux-distro'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/90linux-distro'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/90linux-distro'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/30utility'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/30utility'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/30utility'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/05efi'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/05efi'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/80minix'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/80minix'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/80minix'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/90solaris'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/90solaris'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/90solaris'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/efi/10elilo'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/efi/10elilo'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/efi/10elilo'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/efi/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/efi/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/efi/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/70hurd'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/70hurd'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/70hurd'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/40lsb'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/40lsb'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/40lsb'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/83haiku'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/83haiku'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/83haiku'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/10freedos'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/10freedos'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/10freedos'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/10qnx'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/10qnx'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/mounted/10qnx'
substituteStream(): WARNING: pattern '/usr/share/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/init/10filesystems'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/init/10filesystems'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/init/10filesystems'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/init/10filesystems'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/50mounted-tests'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/lib/os-probes/50mounted-tests'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/bin/os-prober'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/bin/os-prober'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/bin/linux-boot-prober'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/bin/linux-boot-prober'
substituteStream(): WARNING: pattern '/usr/share/os-prober/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/share/common.sh'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/share/common.sh'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/ckq0yj3aixnrw2dvqlxqjdyr35fw18az-os-prober-1.78/share/common.sh'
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

surf-display:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/surf-display/default.nix:54:5:
```
   |
54 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/surf-display/default.nix:29:15:
```
   |
29 |   patches = [ ./pdf-makefile.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

wget2:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/wget2/default.nix:41:5:
```
   |
41 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/wget2/default.nix:46:5:
```
   |
46 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

winusb:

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

xprintidle-ng:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/X11/xprintidle-ng/default.nix:40:5:
```
   |
40 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/tools/X11/xprintidle-ng/default.nix:27:3:
```
   |
27 |   configurePhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
