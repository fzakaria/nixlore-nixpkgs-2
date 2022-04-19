From: "Xiami" <i@f2light.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/zookeeper: Remove .passthru as suggested
Date: Tue, 19 Apr 2022 11:20:38 +0000
Message-ID: <169310.patch.b43999bea087@nixpkgs.nixlore.dev>
In-Reply-To: <169310@nixpkgs.nixlore.dev>
References: <169310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169310/commits/b43999bea087e006f92b7011abccb9ba09d1343a
X-GitHub-Login: Xiami2012
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/zookeeper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/zookeeper.nix b/nixos/modules/services/misc/zookeeper.nix
index 94f0d598b66b..fefbf9a86de4 100644
--- a/nixos/modules/services/misc/zookeeper.nix
+++ b/nixos/modules/services/misc/zookeeper.nix
@@ -116,8 +116,8 @@ in {
 
     jre = mkOption {
       description = "The JRE with which to run Zookeeper";
-      default = cfg.package.passthru.jre;
-      defaultText = literalExpression "pkgs.zookeeper.passthru.jre";
+      default = cfg.package.jre;
+      defaultText = literalExpression "pkgs.zookeeper.jre";
       example = literalExpression "pkgs.jre";
       type = types.package;
     };
