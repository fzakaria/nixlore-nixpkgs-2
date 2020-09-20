From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 20 Sep 2020 17:11:16 +0000
Message-ID: <98316.c695811478@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-695811478
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I'm encountering right now:

gtk needs to be patched because of:

```
$ grep includedir= $(nix-build --no-out-link -A gtk3.dev)/lib/pkgconfig/*
/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/lib/pkgconfig/gail-3.0.pc:includedir=/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev//nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/include
/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/lib/pkgconfig/gdk-3.0.pc:includedir=/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev//nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/include
/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/lib/pkgconfig/gdk-wayland-3.0.pc:includedir=/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev//nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/include
/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/lib/pkgconfig/gdk-x11-3.0.pc:includedir=/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev//nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/include
/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/lib/pkgconfig/gtk+-3.0.pc:includedir=/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev//nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/include
/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/lib/pkgconfig/gtk+-unix-print-3.0.pc:includedir=/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev//nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/include
/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/lib/pkgconfig/gtk+-wayland-3.0.pc:includedir=/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev//nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/include
/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/lib/pkgconfig/gtk+-x11-3.0.pc:includedir=/nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev//nix/store/ic5l0papvxwpfzg94qr4rji0az9cf5yd-gtk+3-3.24.23-dev/include
```
