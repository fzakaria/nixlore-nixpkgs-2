From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _9pfs: add updateScript
Date: Thu, 06 Jul 2023 02:30:59 +0000
Message-ID: <241801.patch.ed3b5eb45c1a@nixpkgs.nixlore.dev>
In-Reply-To: <241801@nixpkgs.nixlore.dev>
References: <241801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241801/commits/ed3b5eb45c1a61adc40654a08c1a9d879f0fb077
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/9pfs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/9pfs/default.nix b/pkgs/tools/filesystems/9pfs/default.nix
index 795ce103d2d1..abb8f695ebcc 100644
--- a/pkgs/tools/filesystems/9pfs/default.nix
+++ b/pkgs/tools/filesystems/9pfs/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, fuse }:
+{ lib, stdenv, fetchFromGitHub, pkg-config, fuse, gitUpdater }:
 
 stdenv.mkDerivation rec {
   pname = "9pfs";
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ fuse ];
   enableParallelBuilding = true;
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     homepage = "https://github.com/ftrvxmtrx/9pfs";
     description = "FUSE-based client of the 9P network filesystem protocol";
