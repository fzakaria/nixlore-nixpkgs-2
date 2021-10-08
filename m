From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] wiretrustee: 0.2.2-beta.1 -> 0.2.3
Date: Fri, 08 Oct 2021 21:47:58 +0000
Message-ID: <141032.patch.5713390d06f7@nixpkgs.nixlore.dev>
In-Reply-To: <141032@nixpkgs.nixlore.dev>
References: <141032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141032/commits/5713390d06f7764be09b9be4ffa8c879d617b396
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wiretrustee/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/wiretrustee/default.nix b/pkgs/tools/networking/wiretrustee/default.nix
index a03f05db7891..a9fc1a551f56 100644
--- a/pkgs/tools/networking/wiretrustee/default.nix
+++ b/pkgs/tools/networking/wiretrustee/default.nix
@@ -5,17 +5,19 @@
 
 buildGoModule rec {
   pname = "wiretrustee";
-  version = "0.2.2-beta.1";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "wiretrustee";
     repo = "wiretrustee";
     rev = "v${version}";
-    sha256 = "1n2hy91f7y32nw7m32vbm9sxh3c0qg4f3pzfd2w7dzk7vl6zrvk7";
+    sha256 = "051c234rvjjkadjhwxs7x3lph40pidvkx7si1cvsrlcnyjrcddcy";
   };
 
   vendorSha256 = "1sz5lbw0cvzspg19n45x8kx5xhs26hf2a726ls1byc6r5cg52hcw";
 
+  # Fails with:
+  # - Failed to write to log, can't make directories for new logfile: mkdir /var: permission denied
   doCheck = false;
 
   meta = with lib; {
