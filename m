From: "Alex Brandt" <alunduil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs-replicate: 1.1.14 -> 1.2.3
Date: Sat, 17 Oct 2020 09:44:20 +0000
Message-ID: <100811.patch.dc1567612cc4@nixpkgs.nixlore.dev>
In-Reply-To: <100811@nixpkgs.nixlore.dev>
References: <100811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100811/commits/dc1567612cc402f880b486af4019d4cd8530aeaf
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build failures when switching to NixOS 20.09 and needs to
be merged into that branch as well.  Let me know if that's another pull
request I need to submit.

I've verified this functions with: `nix-build . -A pkgs.zfs-replicate`
and I no longer get the errors I was getting when switching to 20.09
without this version change.
---
 pkgs/tools/backup/zfs-replicate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
index ff2f6062554f..e2caca96d0c0 100644
--- a/pkgs/tools/backup/zfs-replicate/default.nix
+++ b/pkgs/tools/backup/zfs-replicate/default.nix
@@ -4,11 +4,11 @@
 
 buildPythonApplication rec {
   pname = "zfs-replicate";
-  version = "1.1.14";
+  version = "1.2.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0iqyk6q112ylcqrhrgvgbgqqvaikhwk0sb5kc7kg2wwqdc9rfwys";
+    sha256 = "1f1vjn4xw6xl11z60vsjwkv1msb2g22hvha6lha2vqd6f139vjxj";
   };
 
   checkInputs = [
