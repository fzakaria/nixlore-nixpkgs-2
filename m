From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timeshift: Backport upstream shebang fix
Date: Fri, 04 Aug 2023 09:51:13 +0000
Message-ID: <247093.patch.43ea14602b3a@nixpkgs.nixlore.dev>
In-Reply-To: <247093@nixpkgs.nixlore.dev>
References: <247093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247093/commits/43ea14602b3ae363dbe2d9a6b4a0afedbec4eae3
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos-unstable this is fixed via 23.07.1 bump.
---
 pkgs/applications/backup/timeshift/unwrapped.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
index 8e86b35cf7cc..1d5819c8a62e 100644
--- a/pkgs/applications/backup/timeshift/unwrapped.nix
+++ b/pkgs/applications/backup/timeshift/unwrapped.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , gettext
 , pkg-config
 , vala
@@ -26,6 +27,14 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./timeshift-launcher.patch
+
+    # Use /usr/bin/env bash for shebang
+    # On nixos-unstable this is fixed via 23.07.1 bump
+    # https://github.com/linuxmint/timeshift/pull/209
+    (fetchpatch {
+      url = "https://github.com/linuxmint/timeshift/commit/bb8b2a2020be8c9919310de22f547b46177ed327.patch";
+      hash = "sha256-DyGMxMiUfmm5FCEQD9L7LLj2LxxNVRt+aTNFl4jrH4Y=";
+    })
   ];
 
   postPatch = ''
