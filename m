From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] polychromatic: add usbutils to propagatedBuildInputs
Date: Wed, 08 Jun 2022 17:52:02 +0000
Message-ID: <176932.patch.46f603a63cdb@nixpkgs.nixlore.dev>
In-Reply-To: <176932@nixpkgs.nixlore.dev>
References: <176932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176932/commits/46f603a63cdb5ddeb6ac270fcc1e716070d1139e
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

polychromatic-tray-applet needs to be wrapped with lsusub from usbutils
---
 pkgs/applications/misc/polychromatic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
index 679e179c582b..97b531c6db4e 100644
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -27,6 +27,7 @@
 , sass
 , sassc
 , ibus
+, usbutils
 }:
 
   buildPythonApplication rec {
@@ -55,6 +56,7 @@
       openrazer-daemon
       requests
       ibus
+      usbutils
     ];
 
     nativePropagatedBuildInputs = [
