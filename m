From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunshine: use cuda compatible libstdc++ when building with cuda support
Date: Fri, 02 Jun 2023 21:16:27 +0000
Message-ID: <235655.patch.6e9c733ab5c5@nixpkgs.nixlore.dev>
In-Reply-To: <235655@nixpkgs.nixlore.dev>
References: <235655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235655/commits/6e9c733ab5c59014cce94c7339d69b61c0de88e4
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sunshine/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
index 1767b544f21a..6ee4904baed3 100644
--- a/pkgs/servers/sunshine/default.nix
+++ b/pkgs/servers/sunshine/default.nix
@@ -43,7 +43,10 @@
 , cudaSupport ? config.cudaSupport
 , cudaPackages ? {}
 }:
-stdenv.mkDerivation rec {
+let
+  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+in
+stdenv'.mkDerivation rec {
   pname = "sunshine";
   version = "0.21.0";
 
