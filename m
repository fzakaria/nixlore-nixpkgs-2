From: "Lampros Pitsillos" <hauahx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nwg-displays: added missing dependency
Date: Fri, 18 Aug 2023 08:26:46 +0000
Message-ID: <249909.patch.b73f8a323948@nixpkgs.nixlore.dev>
In-Reply-To: <249909@nixpkgs.nixlore.dev>
References: <249909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249909/commits/b73f8a323948fb819c1675c821a183b78a456adc
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `wlr-randr` package `nwg-displays` fails to launch with
this error :
```
wlr-randr package required, but not found, terminating.
```
---
 pkgs/applications/misc/nwg-displays/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
index 943861a3d71e..d48bc676f06b 100644
--- a/pkgs/applications/misc/nwg-displays/default.nix
+++ b/pkgs/applications/misc/nwg-displays/default.nix
@@ -5,6 +5,7 @@
 , gobject-introspection
 , gtk-layer-shell
 , gtk3
+, wlr-randr
 , pango
 , python310Packages
 , wrapGAppsHook
@@ -31,6 +32,7 @@ python310Packages.buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = [
+    wlr-randr
     atk
     gdk-pixbuf
     gtk-layer-shell
