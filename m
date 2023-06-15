From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xautoclick: rename feature flags to match dominant convention
Date: Thu, 15 Jun 2023 22:28:27 +0000
Message-ID: <238012.patch.9b0e1183f97b@nixpkgs.nixlore.dev>
In-Reply-To: <238012@nixpkgs.nixlore.dev>
References: <238012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238012/commits/9b0e1183f97baf30d68e5b4c73f405f387a471e5
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this commint, following feature flags were used.

```
>> ./aux/popularity-contest.sh fltk
support fltk -- 2
with fltk -- 0
enable fltk -- 0
>> ./aux/popularity-contest.sh gtk
support gtk -- 68
with gtk -- 187
enable gtk -- 30
>> ./aux/popularity-contest.sh qt
support qt -- 2
with qt -- 112
enable qt -- 82
```

This commit renames flags for `qt` and `gtk` to follow most popular convention;
flag for `fltk` is renamed to be consistent within the package.
---
 pkgs/applications/misc/xautoclick/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/xautoclick/default.nix b/pkgs/applications/misc/xautoclick/default.nix
index 3429e80f0540..0b2057d75741 100644
--- a/pkgs/applications/misc/xautoclick/default.nix
+++ b/pkgs/applications/misc/xautoclick/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, xorg, pkg-config
 , cmake, libevdev
-, gtkSupport ? true, gtk3, pcre, glib, wrapGAppsHook
-, fltkSupport ? true, fltk
-, qtSupport ? true, qt5
+, withGtk3 ? true, gtk3, pcre, glib, wrapGAppsHook
+, withFltk ? true, fltk
+, withQt5 ? true, qt5
 }:
 
 stdenv.mkDerivation rec {
@@ -18,9 +18,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config ];
   buildInputs = [ libevdev xorg.libXtst ]
-    ++ lib.optionals gtkSupport [ gtk3 pcre glib wrapGAppsHook ]
-    ++ lib.optionals fltkSupport [ fltk ]
-    ++ lib.optionals qtSupport [ qt5.qtbase qt5.wrapQtAppsHook ];
+    ++ lib.optionals withGtk3 [ gtk3 pcre glib wrapGAppsHook ]
+    ++ lib.optionals withFltk [ fltk ]
+    ++ lib.optionals withQt5 [ qt5.qtbase qt5.wrapQtAppsHook ];
 
   meta = with lib; {
     description = "Autoclicker application, which enables you to automatically click the left mousebutton";
