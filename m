From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable `config.strictDepsByDefault = true` by default
Date: Fri, 07 Oct 2022 12:40:06 +0000
Message-ID: <178468.c1271539845@nixpkgs.nixlore.dev>
In-Reply-To: <178468@nixpkgs.nixlore.dev>
References: <178468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178468#issuecomment-1271539845
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a similar issue to libxml2 with libxslt.

I am building a aarch64-linux NixOS system from master using `config.strictDepsByDefault = true`. I will update the following list with the files in which I had to add `strictDeps = false;` to get a working system:

 * [x] nixos/lib/make-options-doc/default.nix (in optionsJSON): https://github.com/NixOS/nixpkgs/pull/194941
 * [x] pkgs/development/libraries/libxml2/default.nix: https://github.com/NixOS/nixpkgs/pull/194941
 * [x] pkgs/development/libraries/libxslt/default.nix: https://github.com/NixOS/nixpkgs/pull/194941
 * [x] pkgs/development/perl-modules/Po4a/default.nix: https://github.com/NixOS/nixpkgs/pull/218503
 * [x] pkgs/os-specific/linux/kmod/default.nix: https://github.com/NixOS/nixpkgs/pull/218503
 * [x] pkgs/development/libraries/liblouis/default.nix: https://github.com/NixOS/nixpkgs/pull/218503
 * [x] pkgs/top-level/perl-packages.nix: Alien-Libxml2 and XML-LibXSLT: https://github.com/NixOS/nixpkgs/pull/194941
 * [x] pkgs/tools/networking/openssh/common.nix: https://github.com/NixOS/nixpkgs/pull/219308
 * [ ] pkgs/tools/typesetting/tex/texlive/combine.nix (`FORCE_SOURCE_DATE=1 fmtutil --sys --all` is problematic)
 * [x] pkgs/tools/bluetooth/obex-data-server/default.nix: https://github.com/NixOS/nixpkgs/pull/219416
 * [x] pkgs/tools/bluetooth/blueman/default.nix
 * [x] pkgs/tools/misc/system-config-printer/default.nix
 * [x] pkgs/misc/drivers/gutenprint/default.nix: https://github.com/NixOS/nixpkgs/pull/219309
 * [ ] pkgs/misc/cups/filters.nix
 * [x] pkgs/development/libraries/libcbor/default.nix: https://github.com/NixOS/nixpkgs/pull/223705
 * [x] pkgs/development/libraries/openldap/default.nix
 * [x] pkgs/development/libraries/tracker/default.nix: https://github.com/NixOS/nixpkgs/pull/219418
 * [x] pkgs/development/libraries/gjs/default.nix
 * [ ] pkgs/development/libraries/qt-5/modules/qtbase.nix
 * [ ] pkgs/development/libraries/qt-5/modules/qtwayland.nix
 * [ ] pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix
 * [x] haskellPackages.safe-exceptions `ghc-9.6.5: could not execute: hspec-discover`: https://github.com/NixOS/nixpkgs/pull/322008
