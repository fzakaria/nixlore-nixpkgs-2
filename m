From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Rename package to ntfy-sh
Date: Mon, 28 Mar 2022 15:44:27 +0000
Message-ID: <166102.patch.cef54b1248c5@nixpkgs.nixlore.dev>
In-Reply-To: <166102@nixpkgs.nixlore.dev>
References: <166102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166102/commits/cef54b1248c5305ffa934e057b998d383a5c5e4e
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ntfy-sh/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/tools/misc/ntfysh/default.nix  | 29 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 +-
 3 files changed, 29 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/tools/misc/ntfy-sh/default.nix
 delete mode 100644 pkgs/tools/misc/ntfysh/default.nix

diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
new file mode 100644
index 000000000000..6f5a0b011633
--- /dev/null
+++ b/pkgs/tools/misc/ntfy-sh/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "ntfy-sh";
+  version = "1.18.1";
+
+  src = fetchFromGitHub {
+    owner = "binwiederhier";
+    repo = "ntfy";
+    rev = "v${version}";
+    sha256 = "sha256-rXdkNJYpQ8s2BeFRR4fSIuCrdq60me4B3wee64ei8qM=";
+  };
+
+  vendorSha256 = "sha256-7b3cQczQLUZ//5ubKvq8s9U75qJpJaieLN+kzjXIyHg=";
+
+  doCheck = false;
+
+  preBuild = ''
+    make server-deps-static-sites
+  '';
+
+  meta = with lib; {
+    description = "Send push notifications to your phone or desktop via PUT/POST";
+    homepage = "https://ntfy.sh";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ arjan-s ];
+  };
+}
diff --git a/pkgs/tools/misc/ntfysh/default.nix b/pkgs/tools/misc/ntfysh/default.nix
deleted file mode 100644
index 2ed284db9680..000000000000
--- a/pkgs/tools/misc/ntfysh/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, ... }:
-
-buildGoModule rec {
-  pname = "ntfysh";
-  version = "1.18.1";
-
-  src = fetchFromGitHub {
-    owner = "binwiederhier";
-    repo = "ntfy";
-    rev = "v${version}";
-    sha256 = "sha256-rXdkNJYpQ8s2BeFRR4fSIuCrdq60me4B3wee64ei8qM=";
-  };
-
-  vendorSha256 = "sha256-7b3cQczQLUZ//5ubKvq8s9U75qJpJaieLN+kzjXIyHg=";
-
-  doCheck = false;
-
-  preBuild = ''
-    make server-deps-static-sites
-  '';
-
-  meta = with lib; {
-    description = "Send push notifications to your phone or desktop via PUT/POST";
-    homepage = "https://ntfy.sh";
-    license = licenses.asl20;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ arjan-s ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40c9c2580c7b..a627ea763a4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8490,7 +8490,7 @@ with pkgs;
 
   ntfy = callPackage ../tools/misc/ntfy {};
 
-  ntfysh = callPackage ../tools/misc/ntfysh {};
+  ntfy-sh = callPackage ../tools/misc/ntfy-sh {};
 
   ntirpc = callPackage ../development/libraries/ntirpc { };
 
