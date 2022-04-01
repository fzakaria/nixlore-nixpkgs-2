From: "Kevin Robert Stravers" <macocio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openconnect-sso: Init at 4430cb09ae
Date: Fri, 01 Apr 2022 15:28:04 +0000
Message-ID: <166831.patch.e63c85e69f90@nixpkgs.nixlore.dev>
In-Reply-To: <166831@nixpkgs.nixlore.dev>
References: <166831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166831/commits/e63c85e69f903724389badceac8ca3967845ed53
X-GitHub-Login: kstrafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/openconnect-sso/default.nix    | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/networking/openconnect-sso/default.nix

diff --git a/pkgs/tools/networking/openconnect-sso/default.nix b/pkgs/tools/networking/openconnect-sso/default.nix
new file mode 100644
index 000000000000..a52665c436b2
--- /dev/null
+++ b/pkgs/tools/networking/openconnect-sso/default.nix
@@ -0,0 +1,20 @@
+{ lib
+, openconnect
+, python3
+, python3Packages
+, poetry2nix
+, substituteAll
+, qt5
+}@attrs:
+
+let
+  src = builtins.fetchGit {
+      url = "https://github.com/vlaci/openconnect-sso";
+      ref = "master";
+      rev = "4430cb09aefe15108e5f3b40b94ed792fbe9548b";
+  };
+
+  input = builtins.removeAttrs (attrs // { wrapQtAppsHook = qt5.wrapQtAppsHook; }) [ "qt5" ];
+in
+  import (src + /nix/openconnect-sso.nix) input
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a294c4020dc..0e1b39342784 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10974,6 +10974,8 @@ with pkgs;
     openssl = null;
   };
 
+  openconnect-sso = callPackage ../tools/networking/openconnect-sso { };
+
   globalprotect-openconnect = libsForQt5.callPackage ../tools/networking/globalprotect-openconnect { };
 
   ding-libs = callPackage ../tools/misc/ding-libs { };
