From: "Sebastian Blunt" <nix@sebastianblunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockroachdb-bin: Expose version
Date: Sun, 01 Oct 2023 11:50:07 +0000
Message-ID: <258380.patch.e1754aad6ab5@nixpkgs.nixlore.dev>
In-Reply-To: <258380@nixpkgs.nixlore.dev>
References: <258380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258380/commits/e1754aad6ab531799f75908f7e66e156163f0020
X-GitHub-Login: sebastianblunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes it to use pname and version instead of just name so that the
version is visible in tools such as nix search.
---
 pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix b/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
index 88a5accaffde..2e66ce3c646f 100644
--- a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
+++ b/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
@@ -6,7 +6,7 @@
 
 let
   version = "23.1.7";
-  name = "cockroachdb";
+  pname = "cockroachdb";
 
   # For several reasons building cockroach from source has become
   # nearly impossible. See https://github.com/NixOS/nixpkgs/pull/152626
@@ -28,7 +28,7 @@ let
 
 in
 buildFHSEnv {
-  inherit name;
+  inherit pname version;
 
   runScript = "${src}/cockroach";
 
