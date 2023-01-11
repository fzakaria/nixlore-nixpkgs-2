From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gnome theme for qt6
Date: Wed, 11 Jan 2023 00:07:29 +0000
Message-ID: <182580.c1378059448@nixpkgs.nixlore.dev>
In-Reply-To: <182580@nixpkgs.nixlore.dev>
References: <182580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182580#issuecomment-1378059448
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qtwayland` is required for qt5 and qt6, ~~but afaik only on Linux~~ (edit: ignore me, I'm dumb and this is so obviously a linux-only package) so you probably need this diff:

```diff
diff --git a/pkgs/development/libraries/qgnomeplatform/default.nix b/pkgs/development/libraries/qgnomeplatform/default.nix
index 12a41104cfd..b32414f855d 100644
--- a/pkgs/development/libraries/qgnomeplatform/default.nix
+++ b/pkgs/development/libraries/qgnomeplatform/default.nix
@@ -44,11 +44,11 @@ stdenv.mkDerivation rec {
     glib
     gtk3
     qtbase
+    qtwayland
   ] ++ lib.optionals (!useQt6) [
     adwaita-qt
   ] ++ lib.optionals useQt6 [
     adwaita-qt6
-    qtwayland
   ];
 
   # Qt setup hook complains about missing `wrapQtAppsHook` otherwise.
```
