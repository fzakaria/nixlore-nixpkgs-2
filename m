From: "Tom Repetti" <trepetti@cs.columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonvpn-gui: add missing dbus-python dependency
Date: Wed, 08 Jun 2022 14:02:40 +0000
Message-ID: <176908.patch.7ea7eb83ef99@nixpkgs.nixlore.dev>
In-Reply-To: <176908@nixpkgs.nixlore.dev>
References: <176908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176908/commits/7ea7eb83ef99e1a9a982f48ba9856a0cef7ce1c5
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/protonvpn-gui/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
index e69fa4089930..2f28bd5273d0 100644
--- a/pkgs/applications/networking/protonvpn-gui/default.nix
+++ b/pkgs/applications/networking/protonvpn-gui/default.nix
@@ -9,6 +9,7 @@
 , pango
 , webkitgtk
 # Python libs
+, dbus-python
 , protonvpn-nm-lib
 , psutil
 # Optionals
@@ -39,7 +40,8 @@ buildPythonApplication rec {
   ];
 
   buildInputs = [
-    # To avoid enabling strictDeps = false (#56943)
+    dbus-python
+    # To avoid enabling strictDeps = false (#569-43)
     gobject-introspection
     librsvg
     pango
