From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gscan2pdf: fix download URL
Date: Thu, 17 Feb 2022 22:20:16 +0000
Message-ID: <160511.patch.ca4d11bd89ea@nixpkgs.nixlore.dev>
In-Reply-To: <160511@nixpkgs.nixlore.dev>
References: <160511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160511/commits/ca4d11bd89eaf40d89da554e9b77878ab6814ab5
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former one returns a 404 not found error.

(cherry picked from commit 015b5e052239bf6fec6a11da3a8671af980d1214)
---
 pkgs/applications/graphics/gscan2pdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/gscan2pdf/default.nix b/pkgs/applications/graphics/gscan2pdf/default.nix
index 4f76af0afb4f..439913b4609d 100644
--- a/pkgs/applications/graphics/gscan2pdf/default.nix
+++ b/pkgs/applications/graphics/gscan2pdf/default.nix
@@ -13,7 +13,7 @@ perlPackages.buildPerlPackage rec {
   version = "2.12.3";
 
   src = fetchurl {
-    url = "mirror://sourceforge/gscan2pdf/${version}/${pname}-${version}.tar.xz";
+    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.xz";
     sha256 = "tdXTcoI7DnrBsXtXR0r07hz0lDcAjZJad+o4wwxHcOk=";
   };
 
