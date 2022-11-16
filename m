From: "sg2002" <sg2002@gmx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exempi: remove gcc6Stdenv override on i686
Date: Wed, 16 Nov 2022 17:02:06 +0000
Message-ID: <201522.patch.8a1e1572089b@nixpkgs.nixlore.dev>
In-Reply-To: <201522@nixpkgs.nixlore.dev>
References: <201522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201522/commits/8a1e1572089b254583a9b5e5fcb80ce7f7e13bf0
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 753c5d237ff0..4638dff7b813 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6468,7 +6468,6 @@ with pkgs;
 
   exempi = callPackage ../development/libraries/exempi {
     stdenv = if stdenv.isDarwin then stdenv
-             else if stdenv.isi686 then gcc6Stdenv
              else gcc9Stdenv;
     boost  = if stdenv.isDarwin then boost else boost15x;
   };
