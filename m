From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotify-server.ui: fix build
Date: Thu, 22 Sep 2022 10:31:49 +0000
Message-ID: <192416.patch.224eef4911fe@nixpkgs.nixlore.dev>
In-Reply-To: <192416@nixpkgs.nixlore.dev>
References: <192416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192416/commits/224eef4911fe7961e7bb1703a462a14aed9be4e4
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gotify/ui.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/gotify/ui.nix b/pkgs/servers/gotify/ui.nix
index e7350c7d35be..282c865c1541 100644
--- a/pkgs/servers/gotify/ui.nix
+++ b/pkgs/servers/gotify/ui.nix
@@ -29,6 +29,7 @@ yarn2nix-moretea.mkYarnPackage rec {
   buildPhase = ''
     export HOME=$(mktemp -d)
     export WRITABLE_NODE_MODULES="$(pwd)/tmp"
+    export NODE_OPTIONS=--openssl-legacy-provider
     mkdir -p "$WRITABLE_NODE_MODULES"
 
     # react-scripts requires a writable node_modules/.cache, so we have to copy the symlink's contents back
