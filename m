From: "_" <a@b.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmag: init at 19.12.3
Date: Fri, 05 Jun 2020 13:46:18 +0000
Message-ID: <89543.patch.1324be8220b4@nixpkgs.nixlore.dev>
In-Reply-To: <89543@nixpkgs.nixlore.dev>
References: <89543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89543/commits/1324be8220b432123fb07cc5e7624ea6a3360474
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix |  1 +
 pkgs/applications/kde/kmag.nix    | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/applications/kde/kmag.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 60df1f899ded..51b9cf8647cd 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -121,6 +121,7 @@ let
       kio-extras = callPackage ./kio-extras.nix {};
       kldap = callPackage ./kldap.nix {};
       kleopatra = callPackage ./kleopatra.nix {};
+      kmag = callPackage ./kmag.nix {};
       kmahjongg = callPackage ./kmahjongg.nix {};
       kmail = callPackage ./kmail.nix {};
       kmail-account-wizard = callPackage ./kmail-account-wizard.nix {};
diff --git a/pkgs/applications/kde/kmag.nix b/pkgs/applications/kde/kmag.nix
new file mode 100644
index 000000000000..f0a697fec91c
--- /dev/null
+++ b/pkgs/applications/kde/kmag.nix
@@ -0,0 +1,17 @@
+{ 
+  lib
+, mkDerivation
+, extra-cmake-modules
+, kdoctools
+, kconfig, kio, ktextwidgets, kxmlgui
+}:
+
+mkDerivation {
+  name = "kmag";
+  nativeBuildInputs = [ extra-cmake-modules ];
+  buildInputs = [ kdoctools kxmlgui kio ];
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = with lib.maintainers; [ ];
+  };
+}
