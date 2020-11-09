From: "Jamal Fanaian" <jamal@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gp-saml-gui: init at c557c32
Date: Mon, 09 Nov 2020 23:37:55 +0000
Message-ID: <103244.patch.b639276e0154@nixpkgs.nixlore.dev>
In-Reply-To: <103244@nixpkgs.nixlore.dev>
References: <103244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103244/commits/b639276e01541a64ffecbe9869966e0cba16cf92
X-GitHub-Login: jamal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds package for gp-saml-gui. Since the tool is not versioned, we will
use the git hash instead.
---
 pkgs/tools/networking/gp-saml-gui/default.nix | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/networking/gp-saml-gui/default.nix

diff --git a/pkgs/tools/networking/gp-saml-gui/default.nix b/pkgs/tools/networking/gp-saml-gui/default.nix
new file mode 100644
index 000000000000..eccb224bf57c
--- /dev/null
+++ b/pkgs/tools/networking/gp-saml-gui/default.nix
@@ -0,0 +1,27 @@
+{ lib, python3Packages, fetchFromGitHub, gtk3, gobject-introspection, webkitgtk,
+  wrapGAppsHook, glib-networking }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "gp-saml-gui";
+  version = "c557c32ce9429fec2d7054f63195b30b97cba47d";
+
+  src = fetchFromGitHub {
+    owner = "dlenski";
+    repo = pname;
+    rev = version;
+    sha256 = "1yaqd8rf9lhahhdycpdrih70imp771b0ihs66clc7j7c3nxr8lym";
+  };
+
+  nativeBuildInputs = [ wrapGAppsHook webkitgtk gobject-introspection ];
+  buildInputs = [
+    gtk3 glib-networking
+  ];
+
+  propagatedBuildInputs = with python3Packages; [ requests pygobject3 ];
+
+  meta = with lib; {
+    description = "A tool to authenticate to GlobalProtect VPN which uses SAML for authentication";
+    license = licenses.gpl3Only;
+    homepage = "https://github.com/dlenski/gp-saml-gui";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f881a85ccac..9a87071570cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2214,6 +2214,8 @@ in
 
   gotify-cli = callPackage ../tools/misc/gotify-cli { };
 
+  gp-saml-gui = callPackage ../tools/networking/gp-saml-gui { };
+
   gping = callPackage ../tools/networking/gping { };
 
   greg = callPackage ../applications/audio/greg {
