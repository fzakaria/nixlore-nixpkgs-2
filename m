From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] brook: migrate to by-name
Date: Fri, 29 Sep 2023 04:14:27 +0000
Message-ID: <257958.patch.6d631b983eb2@nixpkgs.nixlore.dev>
In-Reply-To: <257958@nixpkgs.nixlore.dev>
References: <257958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257958/commits/6d631b983eb20987d5664e00fcd99bd0c95b7943
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brook/package.nix       | 22 ++++++++++++++++++++++
 pkgs/tools/networking/brook/default.nix | 22 ----------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/br/brook/package.nix
 delete mode 100644 pkgs/tools/networking/brook/default.nix

diff --git a/pkgs/by-name/br/brook/package.nix b/pkgs/by-name/br/brook/package.nix
new file mode 100644
index 000000000000..ed01beeb7838
--- /dev/null
+++ b/pkgs/by-name/br/brook/package.nix
@@ -0,0 +1,22 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "brook";
+  version = "20230606";
+
+  src = fetchFromGitHub {
+    owner = "txthinking";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-F4muuU696YbKcPkpD1LAeyD8ghQAe65UdqV5wS1fATI=";
+  };
+
+  vendorHash = "sha256-uKlO1x5sGM8B1htmvRt9kND7tuH36iLN/Mev77vwZ6M=";
+
+  meta = with lib; {
+    homepage = "https://github.com/txthinking/brook";
+    description = "A cross-platform Proxy/VPN software";
+    license = with licenses; [ gpl3Only ];
+    maintainers = with maintainers; [ xrelkd ];
+  };
+}
diff --git a/pkgs/tools/networking/brook/default.nix b/pkgs/tools/networking/brook/default.nix
deleted file mode 100644
index ed01beeb7838..000000000000
--- a/pkgs/tools/networking/brook/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "brook";
-  version = "20230606";
-
-  src = fetchFromGitHub {
-    owner = "txthinking";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-F4muuU696YbKcPkpD1LAeyD8ghQAe65UdqV5wS1fATI=";
-  };
-
-  vendorHash = "sha256-uKlO1x5sGM8B1htmvRt9kND7tuH36iLN/Mev77vwZ6M=";
-
-  meta = with lib; {
-    homepage = "https://github.com/txthinking/brook";
-    description = "A cross-platform Proxy/VPN software";
-    license = with licenses; [ gpl3Only ];
-    maintainers = with maintainers; [ xrelkd ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 741886333d51..6503488665fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4450,8 +4450,6 @@ with pkgs;
 
   brltty = callPackage ../tools/misc/brltty { };
 
-  brook = callPackage ../tools/networking/brook { };
-
   broot = callPackage ../tools/misc/broot {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
