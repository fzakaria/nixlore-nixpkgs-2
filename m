From: "James Walker" <walkah@walkah.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] plausible: fix webpack with openssl 3
Date: Thu, 29 Sep 2022 05:40:31 +0000
Message-ID: <193458.patch.15d15d6a80d2@nixpkgs.nixlore.dev>
In-Reply-To: <193458@nixpkgs.nixlore.dev>
References: <193458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193458/commits/15d15d6a80d26e22494c9d7bbad34844ce9b172b
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plausible/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
index acf3746de3fd..b3abd130d93c 100644
--- a/pkgs/servers/web-apps/plausible/default.nix
+++ b/pkgs/servers/web-apps/plausible/default.nix
@@ -55,6 +55,7 @@ beamPackages.mixRelease {
   };
 
   postBuild = ''
+    export NODE_OPTIONS=--openssl-legacy-provider # required for webpack compatibility with OpenSSL 3 (https://github.com/webpack/webpack/issues/14532)
     ln -sf ${yarnDeps}/node_modules assets/node_modules
     npm run deploy --prefix ./assets
 
