From: "Alex James" <alex@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.sqlite3: fix sha256
Date: Tue, 21 Jun 2022 04:58:12 +0000
Message-ID: <178401.patch.2303746e118a@nixpkgs.nixlore.dev>
In-Reply-To: <178401@nixpkgs.nixlore.dev>
References: <178401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178401/commits/2303746e118a232922ac854283055b2c32fb2fc7
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependent packages (such as nodePackages.thelounge) started breaking
after 7245b3fb673e8c81596ee13b797d6538b6a91955:

error: hash mismatch in fixed-output derivation '/nix/store/llqji7lm9vrnrb6ha8zvqx0lqlz384hq-node-sqlite3-918052b.drv':
         specified: sha256-ec96SZpzXrYMPJVhlWmRAWIBjfhpj/XEOzc4ZjToB18=
            got:    sha256-aVBFmkxZsosRJtUuZ+cipdEVD7rP7tt6nfpGd4oWigQ=

This commit reverts the sha256 change.
---
 pkgs/development/node-packages/node-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 9c6889ae8880..eed3c82c4a48 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -62291,7 +62291,7 @@ let
       src = fetchgit {
         url = "https://github.com/mapbox/node-sqlite3.git";
         rev = "918052b538b0effe6c4a44c74a16b2749c08a0d2";
-        sha256 = "79cf7a499a735eb60c3c95619569910162018df8698ff5c43b37386634e8075f";
+        sha256 = "6950459a4c59b28b1126d52e67e722a5d1150fbacfeedb7a9dfa46778a168a04";
       };
     };
     "sqlstring-2.3.1" = {
