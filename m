From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] sniffglue: migrate to by-name
Date: Fri, 29 Sep 2023 04:14:23 +0000
Message-ID: <257958.patch.b0d06b26fdd2@nixpkgs.nixlore.dev>
In-Reply-To: <257958@nixpkgs.nixlore.dev>
References: <257958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257958/commits/b0d06b26fdd2fdc9eac07697a534a37e61890afd
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sniffglue/package.nix       | 27 +++++++++++++++++++++
 pkgs/tools/networking/sniffglue/default.nix | 27 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/sn/sniffglue/package.nix
 delete mode 100644 pkgs/tools/networking/sniffglue/default.nix

diff --git a/pkgs/by-name/sn/sniffglue/package.nix b/pkgs/by-name/sn/sniffglue/package.nix
new file mode 100644
index 000000000000..fdedff083b1b
--- /dev/null
+++ b/pkgs/by-name/sn/sniffglue/package.nix
@@ -0,0 +1,27 @@
+{ lib, fetchFromGitHub, rustPlatform, libpcap, libseccomp, pkg-config }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sniffglue";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "kpcyrd";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-8SkwdPaKHf0ZE/MeM4yOe2CpQvZzIHf5d06iM7KPAT8=";
+  };
+
+  cargoSha256 = "sha256-UGvFLW48sakNuV3eXBpCxaHOrveQPXkynOayMK6qs4g=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libpcap libseccomp ];
+
+  meta = with lib; {
+    description = "Secure multithreaded packet sniffer";
+    homepage = "https://github.com/kpcyrd/sniffglue";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ xrelkd ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/networking/sniffglue/default.nix b/pkgs/tools/networking/sniffglue/default.nix
deleted file mode 100644
index fdedff083b1b..000000000000
--- a/pkgs/tools/networking/sniffglue/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, fetchFromGitHub, rustPlatform, libpcap, libseccomp, pkg-config }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "sniffglue";
-  version = "0.15.0";
-
-  src = fetchFromGitHub {
-    owner = "kpcyrd";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-8SkwdPaKHf0ZE/MeM4yOe2CpQvZzIHf5d06iM7KPAT8=";
-  };
-
-  cargoSha256 = "sha256-UGvFLW48sakNuV3eXBpCxaHOrveQPXkynOayMK6qs4g=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ libpcap libseccomp ];
-
-  meta = with lib; {
-    description = "Secure multithreaded packet sniffer";
-    homepage = "https://github.com/kpcyrd/sniffglue";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ xrelkd ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88bfd106332c..d046193ef441 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13297,8 +13297,6 @@ with pkgs;
 
   snmpcheck = callPackage ../tools/networking/snmpcheck { };
 
-  sniffglue = callPackage ../tools/networking/sniffglue { };
-
   snobol4 = callPackage ../development/interpreters/snobol4 { };
 
   snort = callPackage ../applications/networking/ids/snort { };
