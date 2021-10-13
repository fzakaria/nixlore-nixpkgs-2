From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] stdenv: import pkgs.path instead of nixpkgs
Date: Wed, 13 Oct 2021 03:39:09 +0000
Message-ID: <141448.patch.06a046fe79ad@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/06a046fe79ad75dce13c6ab03139da37f4b934e3
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 55e918337ee8..c5da9cfc3b99 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -316,7 +316,7 @@ in with pkgs; rec {
   };
 
   # Get an instance of nixpkgs with these tools
-  pkgsWithTools = import nixpkgs {
+  pkgsWithTools = import pkgs.path {
     inherit localSystem crossSystem bootstrapFiles;
   };
 }
