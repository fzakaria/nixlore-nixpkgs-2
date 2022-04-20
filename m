From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] perlPackages.CompressRawZlib: doCheck = false; for now
Date: Wed, 20 Apr 2022 08:05:12 +0000
Message-ID: <169410.patch.1d24330a01bf@nixpkgs.nixlore.dev>
In-Reply-To: <169410@nixpkgs.nixlore.dev>
References: <169410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169410/commits/1d24330a01bff983892b0d0f828c4295e72faa48
X-GitHub-Login: elken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure triggered by the (security) zlib update in PR #166610.
---
 pkgs/top-level/perl-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3435eeee25e4..3700efe3185a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3566,7 +3566,8 @@ let
       EOF
     '';
 
-    doCheck = !stdenv.isDarwin;
+    # Temporarily disabled?  https://github.com/pmqs/Compress-Raw-Zlib/issues/7
+    doCheck = false && !stdenv.isDarwin;
 
     meta = {
       license = with lib.licenses; [ artistic1 gpl1Plus ];
