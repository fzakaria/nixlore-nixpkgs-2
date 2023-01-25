From: "Guangqing Chen" <hi@goushi.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] use fetchurl instead
Date: Wed, 25 Jan 2023 11:41:03 +0000
Message-ID: <212587.patch.0e31d244c414@nixpkgs.nixlore.dev>
In-Reply-To: <212587@nixpkgs.nixlore.dev>
References: <212587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212587/commits/0e31d244c414fae6fdb3edca8ebc4cb2d15e3475
X-GitHub-Login: gou4shi1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/tools/networking/globalprotect-openconnect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/globalprotect-openconnect/default.nix b/pkgs/tools/networking/globalprotect-openconnect/default.nix
index 0d2fd4fac042..d93413668dc4 100644
--- a/pkgs/tools/networking/globalprotect-openconnect/default.nix
+++ b/pkgs/tools/networking/globalprotect-openconnect/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
   pname = "globalprotect-openconnect";
   version = "1.4.9";
 
-  src = builtins.fetchTarball {
+  src = fetchurl {
     url = "https://github.com/yuezk/GlobalProtect-openconnect/releases/download/v${version}/globalprotect-openconnect-${version}.tar.gz";
     sha256 = "0b7s3gf0gznlpmf9dxfq77254zlxmpajhzzn3scrdrvf413sjl0f";
   };
