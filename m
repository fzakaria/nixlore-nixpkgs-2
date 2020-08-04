From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/package-management/wapm/cli/default.nix
Date: Tue, 04 Aug 2020 19:04:27 +0000
Message-ID: <94675.patch.558327712176@nixpkgs.nixlore.dev>
In-Reply-To: <94675@nixpkgs.nixlore.dev>
References: <94675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94675/commits/558327712176f16d00b599d5c3422c4365115d2f
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/package-management/wapm/cli/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/wapm/cli/default.nix b/pkgs/tools/package-management/wapm/cli/default.nix
index 187a41ebd9ee..fc024ddf00a1 100644
--- a/pkgs/tools/package-management/wapm/cli/default.nix
+++ b/pkgs/tools/package-management/wapm/cli/default.nix
@@ -16,8 +16,7 @@ rustPlatform.buildRustPackage rec {
     sha256 = "0w0ck60xm47b93y803i2b2bpv7nsahzvzda3ll7pjg88f8qz5fx1";
   };
 
-  buildInputs = []
-    ++ stdenv.lib.optionals stdenv.isLinux [ openssl ]
+  buildInputs = stdenv.lib.optionals stdenv.isLinux [ openssl ]
     ++ stdenv.lib.optionals stdenv.isDarwin [ Security ];
 
   meta = with stdenv.lib; {
