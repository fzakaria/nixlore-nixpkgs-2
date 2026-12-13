From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docuseal: export RAILS_ENV and NODE_ENV to the web assets build
Date: Sun, 13 Dec 2026 22:18:27 +0000
Message-ID: <602083.patch.83d4525a6221@nixpkgs.nixlore.dev>
In-Reply-To: <602083@nixpkgs.nixlore.dev>
References: <602083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602083/commits/83d4525a6221505e86912f79941421fc999af34d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/do/docuseal/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docuseal/package.nix b/pkgs/by-name/do/docuseal/package.nix
index 871ce41c1e57..ff67df91964b 100644
--- a/pkgs/by-name/do/docuseal/package.nix
+++ b/pkgs/by-name/do/docuseal/package.nix
@@ -55,8 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     strictDeps = true;
 
-    RAILS_ENV = "production";
-    NODE_ENV = "production";
+    env = {
+      RAILS_ENV = "production";
+      NODE_ENV = "production";
+    };
 
     # no idea how to patch ./bin/shakapacker. instead we execute the two bundle exec commands manually
     buildPhase = ''
