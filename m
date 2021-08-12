From: "Pooya Moradi" <pvonmoradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] easypdkprog: move the directory to pkgs/development/embedded/
Date: Thu, 12 Aug 2021 19:02:32 +0000
Message-ID: <133653.patch.f60a6512a398@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653/commits/f60a6512a398f01841316559460132e25e6b4089
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/easypdkprog/default.nix          | 27 +++++++++++++++++++
 .../tools/misc/easypdkprog/default.nix        | 27 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 28 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/embedded/easypdkprog/default.nix
 delete mode 100644 pkgs/development/tools/misc/easypdkprog/default.nix

diff --git a/pkgs/development/embedded/easypdkprog/default.nix b/pkgs/development/embedded/easypdkprog/default.nix
new file mode 100644
index 000000000000..92d1a550ea80
--- /dev/null
+++ b/pkgs/development/embedded/easypdkprog/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, lib, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "easypdkprog";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "free-pdk";
+    repo = "easy-pdk-programmer-software";
+    rev = version;
+    sha256 = "0hc3gdmn6l01z63hzzwdhbdyy288gh5v219bsfm8fb1498vpnd6f";
+  };
+
+  installPhase = ''
+    install -Dm755 -t $out/bin easypdkprog
+  '' + lib.optionalString stdenv.isLinux ''
+    install -Dm644 -t $out/etc/udev/rules.d Linux_udevrules/70-stm32vcp.rules
+  '';
+
+  meta = with lib; {
+    description = "Read, write and execute programs on PADAUK microcontroller";
+    homepage = "https://github.com/free-pdk/easy-pdk-programmer-software";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ david-sawatzke ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/misc/easypdkprog/default.nix b/pkgs/development/tools/misc/easypdkprog/default.nix
deleted file mode 100644
index 92d1a550ea80..000000000000
--- a/pkgs/development/tools/misc/easypdkprog/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv, lib, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-  pname = "easypdkprog";
-  version = "1.3";
-
-  src = fetchFromGitHub {
-    owner = "free-pdk";
-    repo = "easy-pdk-programmer-software";
-    rev = version;
-    sha256 = "0hc3gdmn6l01z63hzzwdhbdyy288gh5v219bsfm8fb1498vpnd6f";
-  };
-
-  installPhase = ''
-    install -Dm755 -t $out/bin easypdkprog
-  '' + lib.optionalString stdenv.isLinux ''
-    install -Dm644 -t $out/etc/udev/rules.d Linux_udevrules/70-stm32vcp.rules
-  '';
-
-  meta = with lib; {
-    description = "Read, write and execute programs on PADAUK microcontroller";
-    homepage = "https://github.com/free-pdk/easy-pdk-programmer-software";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ david-sawatzke ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5b0eed416e3..92a39242d65b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13689,7 +13689,7 @@ with pkgs;
 
   drush = callPackage ../development/tools/misc/drush { };
 
-  easypdkprog = callPackage ../development/tools/misc/easypdkprog { };
+  easypdkprog = callPackage ../development/embedded/easypdkprog { };
 
   editorconfig-checker = callPackage ../development/tools/misc/editorconfig-checker { };
 
