From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Fri, 22 Oct 2021 15:16:34 +0000
Message-ID: <141264.rc734634618@nixpkgs.nixlore.dev>
In-Reply-To: <141264.rc732497047@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.rc732497047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r734634618
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/client-gnome.nix b/pkgs/applications/networking/instant-messengers/jami/client-gnome.nix
> @@ -31,11 +32,15 @@ stdenv.mkDerivation {
> [...]
>      cmake
> -    wrapQtAppsHook
>      wrapGAppsHook
>    ];
> +  # Needed because jami-libclient propagates qtbase which is also needed here
> +  # from some reason. Eventually qt wrapping is not needed for this package and
> +  # it does not depend on qt.
> +  dontWrapQtApps = true;

Here is the log.
```
** Message: 23:12:03.277: Jami GNOME client version: 20211005.2.251ac7d
../src/intel/isl/isl.c:2024: FINISHME: ../src/intel/isl/isl.c:isl_surf_supports_ccs: CCS for 3D textures is disabled, but a workaround is available.
No migration required
QSQLITE not supported
QDBusMarshaller: type `VectorString' attempts to redefine basic D-BUS type 'as' (QStringList) (Did you forget to call beginStructure() ?)
QDBusMarshaller: type `MapStringVectorString' produces invalid D-BUS signature `a{s}' (Did you forget to call beginStructure() ?)
QDBusMarshaller: type `QMap<QString,MapStringVectorString>' produces invalid D-BUS signature `a{s}' (Did you forget to call beginStructure() ?)

(jami-gnome:2643): Gtk-CRITICAL **: 23:12:03.633: gtk_scrolled_window_add: assertion 'child_widget == NULL' failed

(jami-gnome:2643): Gtk-WARNING **: 23:12:03.671: Theme parsing error: <data>:1:270: not a number
QDBusConnection: name 'cx.ring.Ring' had owner '' but we thought it was ':1.100'
NewAccountModelPimpl::slotVolatileAccountDetailsChanged, can't find  "b4128b5c1abd52e5"
Syncing lrc accounts list with the daemon
"detected new account e65580c2a305caff"
QSQLITE not supported
NewAccountModelPimpl::slotVolatileAccountDetailsChanged, can't find  "e65580c2a305caff"
NewAccountModelPimpl::slotVolatileAccountDetailsChanged, can't find  "b4128b5c1abd52e5"
NewAccountModelPimpl::slotVolatileAccountDetailsChanged, can't find  "e65580c2a305caff"
NewAccountModelPimpl::slotVolatileAccountDetailsChanged, can't find  "e65580c2a305caff"
NewAccountModelPimpl::slotVolatileAccountDetailsChanged, can't find  "e65580c2a305caff"
```
The screenshot

![图片](https://user-images.githubusercontent.com/36977733/138480099-5d2cf29c-3ee5-4adb-9f09-13e418eb8640.png)
