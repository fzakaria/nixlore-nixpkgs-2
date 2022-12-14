From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webtorrent_desktop: 0.21.0 -> 0.24.0
Date: Wed, 14 Dec 2022 21:01:57 +0000
Message-ID: <206051.rc1048968232@nixpkgs.nixlore.dev>
In-Reply-To: <206051.patch.9ba5756210ec@nixpkgs.nixlore.dev>
References: <206051@nixpkgs.nixlore.dev> <206051.patch.9ba5756210ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206051#discussion_r1048968232
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/webtorrent_desktop/default.nix b/pkgs/applications/video/webtorrent_desktop/default.nix
> @@ -33,7 +37,7 @@ runCommand "${pname}-${version}" rec {
>        fontconfig freetype gdk-pixbuf glib gtk3 pango libuuid libX11
>        libXScrnSaver libXcomposite libXcursor libXdamage libXext
>        libXfixes libXi libXrandr libXrender libXtst libxcb nspr nss
> -      stdenv.cc.cc udev
> +      stdenv.cc.cc udev libdrm mesa

I think this also needs the gappswrapper.

I get this when trying to get a file dialog:

```
[nix-shell:~/.cache/nixpkgs-review/pr-206051]$ WebTorrent 
init: 503.163ms
Xlib: sequence lost (0x10202 > 0x203) in reply type 0xc!
Xlib: sequence lost (0x10e4b > 0xe4f) in reply type 0x23!
Cannot upload crash dump: cannot exec /usr/bin/wget

Unexpected crash report id length
Failed to get crash dump id.
Report Id: 

(WebTorrent:2): GLib-GIO-ERROR **: 22:00:03.088: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Cannot upload crash dump: cannot exec /usr/bin/wget

Unexpected crash report id length
Failed to get crash dump id.
Report Id: 
```

It's a bit tricky with buildFHSEnvUserEnv but maybe you find a way?
