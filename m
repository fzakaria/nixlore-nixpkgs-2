From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] denaro: 2023.6.2 -> 2023.8.0
Date: Wed, 23 Aug 2023 18:41:52 +0000
Message-ID: <250883.r1592198535@nixpkgs.nixlore.dev>
In-Reply-To: <250883@nixpkgs.nixlore.dev>
References: <250883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250883#pullrequestreview-1592198535
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Crashes creating a new account and add a transaction:
```
Unhandled exception. System.InvalidCastException: Unable to cast object of type 'GObject.Object' to type 'GdkPixbuf.Pixbuf'.
   at GObject.Internal.ObjectWrapper.WrapHandle[T](IntPtr handle, Boolean ownedRef)
   at GObject.Internal.ObjectWrapper.WrapNullableHandle[T](IntPtr handle, Boolean ownedRef)
   at GdkPixbuf.PixbufLoader.GetPixbuf()
   at NickvisionMoney.GNOME.Views.AccountView.DrawGraph(Context ctx, GraphType type, Int32 width, Int32 height) in /build/source/NickvisionMoney.GNOME/Views/AccountView.cs:line 501
   at NickvisionMoney.GNOME.Views.AccountView.<.ctor>b__69_34(DrawingArea area, Context ctx, Int32 width, Int32 height) in /build/source/NickvisionMoney.GNOME/Views/AccountView.cs:line 275
   at Gtk.Internal.DrawingAreaDrawFuncNotifiedHandler.<.ctor>b__4_0(IntPtr drawingArea, IntPtr cr, Int32 width, Int32 height, IntPtr userData)
Aborted (core dumped)
```
Fix:
```patch
diff --git a/pkgs/applications/finance/denaro/default.nix b/pkgs/applications/finance/denaro/default.nix
index af0b4bd1546c..c2ed1248f3a6 100644
--- a/pkgs/applications/finance/denaro/default.nix
+++ b/pkgs/applications/finance/denaro/default.nix
@@ -54,6 +54,7 @@ buildDotnetModule rec {
     gtk4
     libadwaita
     glib # Fixes "Could not retrieve parent type - is the typeid valid?"
+    gdk-pixbuf
   ];
 
   passthru.updateScript = ./update.sh;
```
