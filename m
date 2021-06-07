From: "natto1784" <singh.amneesh1784@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Revert "anup: init at 0.4.0"
Date: Mon, 07 Jun 2021 15:55:30 +0000
Message-ID: <126086.patch.2183e8dc8c22@nixpkgs.nixlore.dev>
In-Reply-To: <126086@nixpkgs.nixlore.dev>
References: <126086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126086/commits/2183e8dc8c226462b603766803415991cd321d57
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 00c6238f50fb4cc8759a2696b8470d35a5d5388f.
---
 maintainers/maintainer-list.nix         |  6 ------
 pkgs/applications/misc/anup/default.nix | 27 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 35 deletions(-)
 delete mode 100644 pkgs/applications/misc/anup/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 538de4733c20..2448ad3f93da 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7185,12 +7185,6 @@
     githubId = 818502;
     name = "Nathan Yong";
   };
-  natto1784 = {
-    email = "natto@weirdnatto.in";
-    github = "natto1784";
-    githubId = 56316606;
-    name = "Amneesh Singh";
-  };
   nbren12 = {
     email = "nbren12@gmail.com";
     github = "nbren12";
diff --git a/pkgs/applications/misc/anup/default.nix b/pkgs/applications/misc/anup/default.nix
deleted file mode 100644
index def7625cbb42..000000000000
--- a/pkgs/applications/misc/anup/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub, sqlite, xdg_utils }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "anup";
-  version = "0.4.0";
-  src = fetchFromGitHub {
-    owner = "Acizza";
-    repo = "anup";
-    rev = version;
-    sha256 = "sha256-4pXF4p4K8+YihVB9NdgT6bOidmQEgWXUbcbvgXJ0IDA=";
-  };
-
-  buildInputs = [
-    sqlite.dev
-    xdg_utils
-  ];
-
-  cargoSha256 = "sha256-1TA2HDHKA3twFtlAWaC2zcRzS8TJwcbBt1OTQ3hC3qM=";
-
-  meta = with lib; {
-    description = "An anime tracker for AniList featuring a TUI";
-    license = licenses.agpl3Only;
-    homepage = "https://github.com/Acizza/anup";
-    maintainers = with maintainers; [ natto1784 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 722f016e96b2..19cbe826b9fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1061,8 +1061,6 @@ in
 
   antora = callPackage ../development/tools/documentation/antora {};
 
-  anup = callPackage ../applications/misc/anup {};
-
   apfs-fuse = callPackage ../tools/filesystems/apfs-fuse { };
 
   apk-tools = callPackage ../tools/package-management/apk-tools {
