From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: broken adwaita-dark for Qt apps
Date: Mon, 22 Nov 2021 00:44:14 +0000
Message-ID: <146837.c974951437@nixpkgs.nixlore.dev>
In-Reply-To: <146837@nixpkgs.nixlore.dev>
References: <146837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146837#issuecomment-974951437
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I’m trying to test it (overriding qtbase for unstable versions of *audacious* to one from stable nixpkgs) but it fails to compile because it can’t find `curl` somehow :shrug: Any ideas how to test it?
``` nix
{ pkgs ? import <nixpkgs> {}
, pkgs-unstable ? import <nixos-unstable> {}
}:
pkgs.mkShell {
  buildInputs = [
    (pkgs-unstable.audacious.override {
      inherit (pkgs.libsForQt5) mkDerivation qtbase qtmultimedia;
    })
  ];
}
```
```
...
checking for the common suffixes of directories in the library search path... lib,lib,lib64
checking for CFPreferencesCopyAppValue... no
checking for CFLocaleCopyPreferredLanguages... no
checking for GNU gettext in libc... yes
checking whether to use NLS... yes
checking where the gettext function comes from... libc
checking for AUDACIOUS... yes
checking for XML... yes
checking for ADLIB... no
configure: WARNING: AdLib support disabled due to missing dependency: adplug
checking for CDIO... yes
checking for LIBFLAC... no
configure: error: Missing dependency for FLAC support: flac >= 1.2.1
builder for '/nix/store/xpr5z4fd4q22r1dw7l84670myy81pxk8-audacious-4.0.5.drv' failed with exit code 1
error: build of '/nix/store/xpr5z4fd4q22r1dw7l84670myy81pxk8-audacious-4.0.5.drv' failed
```
