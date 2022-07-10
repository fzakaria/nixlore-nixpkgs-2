From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ginac: mark as unbroken on darwin
Date: Sun, 10 Jul 2022 03:12:21 +0000
Message-ID: <180915.patch.9df44cc54023@nixpkgs.nixlore.dev>
In-Reply-To: <180915@nixpkgs.nixlore.dev>
References: <180915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180915/commits/9df44cc54023fa59258fc68b17d3061b1aae516b
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked as broken by #173671 but builds and works fine on darwin, with
sandbox enabled.
---
 pkgs/applications/science/math/ginac/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/math/ginac/default.nix b/pkgs/applications/science/math/ginac/default.nix
index a723fc720f10..2e18801a8812 100644
--- a/pkgs/applications/science/math/ginac/default.nix
+++ b/pkgs/applications/science/math/ginac/default.nix
@@ -25,7 +25,6 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--disable-rpath" ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "GiNaC is Not a CAS";
     homepage = "https://www.ginac.de/";
     maintainers = with maintainers; [ lovek323 ];
