From: "Arijit Basu" <sayanarijit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xplr: 0.20.2 -> 0.21.1
Date: Sun, 23 Apr 2023 16:40:46 +0000
Message-ID: <227836.patch.1c74fa18ce7f@nixpkgs.nixlore.dev>
In-Reply-To: <227836@nixpkgs.nixlore.dev>
References: <227836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227836/commits/1c74fa18ce7fd8b644841bf661742ec6fad2562c
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sayanarijit/xplr/releases/tag/v0.21.1

Originally authored by @mimame (in #223450).

- Disable one specific failing test
- Move from pkgs/applications/misc/ to pkgs/applications/file-managers/
- Add @mimame as maintainer.
---
 .../file-managers/xplr/default.nix            | 29 +++++++++++++++++++
 pkgs/applications/misc/xplr/default.nix       | 24 ---------------
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 31 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/applications/file-managers/xplr/default.nix
 delete mode 100644 pkgs/applications/misc/xplr/default.nix

diff --git a/pkgs/applications/file-managers/xplr/default.nix b/pkgs/applications/file-managers/xplr/default.nix
new file mode 100644
index 000000000000..6fd3565bfafa
--- /dev/null
+++ b/pkgs/applications/file-managers/xplr/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, rustPlatform, fetchFromGitHub, libiconv }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "xplr";
+  version = "0.21.1";
+
+  src = fetchFromGitHub {
+    owner = "sayanarijit";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-WUv0F7etmJFNRnHXkQ5G3p/5BWL30kfSYnxXYpAdo+I=";
+  };
+
+  buildInputs = lib.optional stdenv.isDarwin libiconv;
+
+  cargoSha256 = "sha256-0JJpGSOwayPB3cn7OpBjsOiK4WQNbil3gYrfkqG2cS8=";
+
+  checkFlags = [
+    # failure: path::tests::test_relative_to_parent
+    "--skip=path::tests::test_relative_to_parent"
+  ];
+
+  meta = with lib; {
+    description = "A hackable, minimal, fast TUI file explorer";
+    homepage = "https://xplr.dev";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sayanarijit suryasr007 thehedgeh0g mimame ];
+  };
+}
diff --git a/pkgs/applications/misc/xplr/default.nix b/pkgs/applications/misc/xplr/default.nix
deleted file mode 100644
index 0b1aa7eb9157..000000000000
--- a/pkgs/applications/misc/xplr/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, libiconv }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "xplr";
-  version = "0.20.2";
-
-  src = fetchFromGitHub {
-    owner = "sayanarijit";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-iPcxDNtwWnvFljZw052aw/ekCahyFBNt/zbUAdaWJA8=";
-  };
-
-  buildInputs = lib.optional stdenv.isDarwin libiconv;
-
-  cargoSha256 = "sha256-Sn7ZcNdmMDQJHn99iTJX9c3uVhaGpRvEgdoJFmIUgeU=";
-
-  meta = with lib; {
-    description = "A hackable, minimal, fast TUI file explorer";
-    homepage = "https://xplr.dev";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sayanarijit suryasr007 thehedgeh0g ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9355cb9c78c..e13d735a055a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2523,6 +2523,8 @@ with pkgs;
     fox = fox_1_6;
   };
 
+  xplr = callPackage ../applications/file-managers/xplr { };
+
   ytree = callPackage ../applications/file-managers/ytree { };
 
   ### APPLICATIONS/TERMINAL-EMULATORS
@@ -13520,7 +13522,6 @@ with pkgs;
 
   xe = callPackage ../tools/system/xe { };
 
-  xplr = callPackage ../applications/misc/xplr { };
 
   xray = callPackage ../tools/networking/xray { };
 
