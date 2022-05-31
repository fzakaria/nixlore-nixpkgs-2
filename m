From: "polynomialspace" <github@polynomial.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: broken = stdenv.isDarwin -> stdenv.isDarwin && stdenv.isx86_64
Date: Tue, 31 May 2022 22:27:42 +0000
Message-ID: <175653.patch.ab67a02a10df@nixpkgs.nixlore.dev>
In-Reply-To: <175653@nixpkgs.nixlore.dev>
References: <175653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175653/commits/ab67a02a10dffaa1c08bc14e7c8dfbd392a169b5
X-GitHub-Login: polynomialspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hugo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
index d4d76551a6de..070727b772a4 100644
--- a/pkgs/applications/misc/hugo/default.nix
+++ b/pkgs/applications/misc/hugo/default.nix
@@ -33,7 +33,7 @@ buildGoModule rec {
   '';
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
+    broken = stdenv.isDarwin && stdenv.isx86_64;
     description = "A fast and modern static website engine";
     homepage = "https://gohugo.io";
     license = licenses.asl20;
