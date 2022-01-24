From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixinsight: init at 1.8.8-12
Date: Mon, 24 Jan 2022 20:05:34 +0000
Message-ID: <155159.rc791110569@nixpkgs.nixlore.dev>
In-Reply-To: <155159.patch.41075e290047@nixpkgs.nixlore.dev>
References: <155159@nixpkgs.nixlore.dev> <155159.patch.41075e290047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155159#discussion_r791110569
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pixinsight/default.nix b/pkgs/applications/graphics/pixinsight/default.nix
> @@ -0,0 +1,127 @@
> +{ stdenv, lib, requireFile, wrapQtAppsHook, autoPatchelfHook, makeWrapper, unixtools, fakeroot
> +, mime-types, libGL, libpulseaudio, alsa-lib, nss, gd, gst_all_1, nspr, expat, fontconfig
> +, dbus, glib, zlib, openssl, libdrm, cups, avahi-compat, xorg, wayland, libudev0-shim
> +# Qt 5 subpackages
> +, qt5

Since you used `libsForQt5.callPackage`, the `qt5` subpackages should already be in scope:
```suggestion
, qtbase, qtgamepad, qtserialport, qtserialbus, qtvirtualkeyboard, qtmultimedia, qtwebkit
```
