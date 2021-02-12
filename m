From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Cleanups and maintainerships collection
Date: Fri, 12 Feb 2021 13:10:09 +0000
Message-ID: <112855.c778186050@nixpkgs.nixlore.dev>
In-Reply-To: <112855@nixpkgs.nixlore.dev>
References: <112855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112855#issuecomment-778186050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112855` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- spring: log https://termbin.com/57ju <https://termbin.com/57ju>
- springLobby: log was empty

  1 package failed to build and are new build failure:

- ncpamixer: log https://termbin.com/7ndc <https://termbin.com/7ndc>

51 packages built:

- adapta-gtk-theme
- asciidoc-full
- asciidoc-full-with-plugins
- btrbk
- ccache
- ccacheStdenv
- ccacheWrapper
- cdimgtools
- chrome-gnome-shell
- clevis
- cod
- colordiff
- diffoscope
- disorderfs
- du-dust
- duf
- flexget
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gron
- herbstluftwm
- knightos-genkfs
- knightos-kimg
- knightos-mkrom
- knightos-mktiupgrade
- luksmeta
- pantheon.elementary-session-settings
- pkgdiff
- pup
- python37Packages.nmigen-boards
- python37Packages.transmissionrpc
- python37Packages.yq
- python38Packages.nmigen-boards
- python38Packages.transmissionrpc
- yq (python38Packages.yq)
- python39Packages.nmigen-boards
- python39Packages.transmissionrpc
- python39Packages.yq
- ranger
- rep
- sourceHighlight
- tang
- tig
- udiskie
- wdiff

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

btrbk:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/etc' doesn't match anything in file './doc/Makefile'
substituteStream(): WARNING: pattern '/bin/date' doesn't match anything in file 'contrib/cron/btrbk-mail'
substituteStream(): WARNING: pattern '/bin/echo' doesn't match anything in file 'contrib/cron/btrbk-mail'
substituteStream(): WARNING: pattern '$btrbk' doesn't match anything in file 'contrib/cron/btrbk-mail'
```
Please check the offending substituteInPlace for typos or changes in source.
warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/backup/btrbk/default.nix:47:5:
```
   |
47 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/backup/btrbk/default.nix:15:3:
```
   |
15 |   buildInputs = with perlPackages; [ perl DateCalc ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

spring:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'static constexpr const GLubyte* qcriProcName' doesn't match anything in file './rts/Rendering/GL/myGL.cpp'
```
Please check the offending substituteInPlace for typos or changes in source.
warning: attribute-typo
A likely typo in `rev` argument was found, did you mean `meta`, `src` or `srcs`?

Near pkgs/games/spring/default.nix:12:3:
```
   |
12 |   rev = "f266c8107b3e5dda5a78061ef00ca0ed8736d6f2";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/spring/default.nix:60:5:
```
   |
60 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
p7zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/games/spring/default.nix:44:3:
```
   |
44 |   buildInputs = [ lzma boost libdevil zlib p7zip openal libvorbis freetype SDL2
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/games/spring/default.nix:44:3:
```
   |
44 |   buildInputs = [ lzma boost libdevil zlib p7zip openal libvorbis freetype SDL2
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
