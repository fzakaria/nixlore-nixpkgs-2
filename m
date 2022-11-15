From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom screen sharing on Gnome wayland
Date: Tue, 15 Nov 2022 17:53:22 +0000
Message-ID: <107233.c1315671165@nixpkgs.nixlore.dev>
In-Reply-To: <107233@nixpkgs.nixlore.dev>
References: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-1315671165
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the error message, the list of OSes checked for are
* Ubuntu 17 and above
* Fedora 25 and above
* Debian 9 and above
* CentOS 8 and above
* OpenSUSE Leap 15 and above
* Oracle Linux 8 and above
* RHEL 8 and above
* Mageia 7 and above
* Arch Linux
* AnterGos
* Manjaro

Doing a `strings` dump on _opt/zoom/.zoom_ binary reveals
```
$ strings opt/zoom/.zoom
...
debian
fedora
centos
rhel
mageia
opensuse
antergos
manjaro
...
```
and looking at it in a hex editor shows these to be all adjacent null terminated strings.

Seems likely replacing one of these with `nixos` via the following overlay in _~/.config/nixpkgs/overlays/zoom-us.nix_ would likely be another way to get you passed the OS check
```
self: super: with self; {
  zoom-us = super.zoom-us.overrideAttrs (attrs: {
    nativeBuildInputs = attrs.nativeBuildInputs or [] ++ [
      bbe
    ];               
    postFixup = ''
      cp $out/opt/zoom/zoom .
      bbe -e 's/\0manjaro\0/\0nixos\0\0\0/' < zoom > $out/opt/zoom/zoom
    '' + attrs.postFixup or "";
  } );
}
```
and indeed it does (although it still doesn't work for me as I am running sway instead of gnome).
