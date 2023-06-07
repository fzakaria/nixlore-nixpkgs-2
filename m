From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "shavee: move to games/doom-ports"
Date: Wed, 07 Jun 2023 02:26:02 +0000
Message-ID: <236385.patch.4ee783418fc7@nixpkgs.nixlore.dev>
In-Reply-To: <236385@nixpkgs.nixlore.dev>
References: <236385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236385/commits/4ee783418fc7d7eccd6a3c4572d3d02a2a3d65d0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 602aea50a14dd6f0259fe6e7ac43e121791aab11.

This reverts a mistake made when moving some expressions to doom-ports.
---
 pkgs/applications/misc/shavee/default.nix | 39 +++++++++++++++++++++++
 pkgs/games/doom-ports/shavee/default.nix  | 39 -----------------------
 pkgs/top-level/all-packages.nix           |  4 +--
 3 files changed, 41 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/applications/misc/shavee/default.nix
 delete mode 100644 pkgs/games/doom-ports/shavee/default.nix

diff --git a/pkgs/applications/misc/shavee/default.nix b/pkgs/applications/misc/shavee/default.nix
new file mode 100644
index 000000000000..12ba3fbf6c3b
--- /dev/null
+++ b/pkgs/applications/misc/shavee/default.nix
@@ -0,0 +1,39 @@
+{ lib, pkgs, rustPlatform, fetchFromGitHub, pkg-config, openssl, zlib,stdenv, pam }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "shavee";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "ashuio";
+    repo = "shavee";
+    rev = "v${version}";
+    sha256 = "sha256-41wJ3QBZdmCl7v/6JetXhzH2zF7tsKYMKZY1cKhByX8=";
+  };
+
+  cargoSha256 = "sha256-iNGn5KknSNgazFSu6Nur7AkKVb6qKMxuFwTdCz5djWU=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+    pam
+  ];
+
+   # these tests require network access
+  checkFlags = [
+    "--skip=filehash::tests::remote_file_hash"
+    "--skip=filehash::tests::get_filehash_unit_test"
+  ];
+
+  meta = with lib; {
+    description = "A Program to automatically decrypt and mount ZFS datasets using Yubikey HMAC as 2FA or any File on USB/SFTP/HTTPS.";
+    homepage = "https://github.com/ashuio/shavee";
+    license = licenses.mit;
+    maintainers = with maintainers; [jasonodoom];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/games/doom-ports/shavee/default.nix b/pkgs/games/doom-ports/shavee/default.nix
deleted file mode 100644
index 12ba3fbf6c3b..000000000000
--- a/pkgs/games/doom-ports/shavee/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, pkgs, rustPlatform, fetchFromGitHub, pkg-config, openssl, zlib,stdenv, pam }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "shavee";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "ashuio";
-    repo = "shavee";
-    rev = "v${version}";
-    sha256 = "sha256-41wJ3QBZdmCl7v/6JetXhzH2zF7tsKYMKZY1cKhByX8=";
-  };
-
-  cargoSha256 = "sha256-iNGn5KknSNgazFSu6Nur7AkKVb6qKMxuFwTdCz5djWU=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-    zlib
-    pam
-  ];
-
-   # these tests require network access
-  checkFlags = [
-    "--skip=filehash::tests::remote_file_hash"
-    "--skip=filehash::tests::get_filehash_unit_test"
-  ];
-
-  meta = with lib; {
-    description = "A Program to automatically decrypt and mount ZFS datasets using Yubikey HMAC as 2FA or any File on USB/SFTP/HTTPS.";
-    homepage = "https://github.com/ashuio/shavee";
-    license = licenses.mit;
-    maintainers = with maintainers; [jasonodoom];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f3139461e5a..c9f99378c8a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34155,6 +34155,8 @@ with pkgs;
 
   shadowfox = callPackage ../tools/networking/shadowfox { };
 
+  shavee = callPackage ../applications/misc/shavee { };
+
   shell_gpt = callPackage ../tools/misc/shell_gpt { };
 
   shfmt = callPackage ../tools/text/shfmt { };
@@ -36233,8 +36235,6 @@ with pkgs;
 
   rbdoom-3-bfg = callPackage ../games/doom-ports/rbdoom-3-bfg { };
 
-  shavee = callPackage ../games/doom-ports/shavee { };
-
   slade = callPackage ../games/doom-ports/slade {
     wxGTK = wxGTK32.override {
       withWebKit = true;
