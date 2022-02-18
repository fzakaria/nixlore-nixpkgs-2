From: "NIXFOREVERNIX" <96685074+NIXFOREVERNIX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.Net-SSLeay: 1.88 -> 1.92
Date: Fri, 18 Feb 2022 10:20:28 +0000
Message-ID: <160598.patch.3ac22f7f4038@nixpkgs.nixlore.dev>
In-Reply-To: <160598@nixpkgs.nixlore.dev>
References: <160598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160598/commits/3ac22f7f403872a98f747fc29524ec33208c3c05
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 599053f3f4d0..5b93f19efa35 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24883,7 +24883,7 @@ let
     };
     SKIP_SAX_INSTALL = 1;
     buildInputs = [ AlienBuild AlienLibxml2 ]
-      ++ lib.optional stdenv.isDarwin pkgs.libiconv ++ lib.optional stdenv.isDarwin pkgs.zlib ;
+      ++ lib.optionals stdenv.isDarwin with pkgs; [ libiconv zlib ];
     propagatedBuildInputs = [ XMLSAX ];
   };
 
