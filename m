From: "Adam Joseph" <54836058+a-m-joseph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] Update pkgs/stdenv/linux/default.nix
Date: Fri, 01 Jul 2022 21:11:12 +0000
Message-ID: <179844.patch.a9e0d864119c@nixpkgs.nixlore.dev>
In-Reply-To: <179844@nixpkgs.nixlore.dev>
References: <179844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179844/commits/a9e0d864119c0313ece2cbb836c71821818e38c1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sternenseemann <sternenseemann@systemli.org>
---
 pkgs/stdenv/linux/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index ad5a91f9340e..4983c819216a 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -352,7 +352,7 @@ in
       gmp = super.gmp.override { stdenv = self.stdenv; };
 
       # coreutils gets rebuilt both here and also in the final stage; we rename this one to avoid confusion
-      coreutils = super.coreutils.overrideAttrs (a: a // { name = "coreutils-stage4"; });
+      coreutils = super.coreutils.overrideAttrs (_: { pname = "coreutils-stage4"; });
 
       gcc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
         nativeTools = false;
