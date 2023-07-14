From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] temporal-cli: Set meta.platforms to fix missing Hydra builds
Date: Fri, 14 Jul 2023 17:13:39 +0000
Message-ID: <243518.patch.e02835447996@nixpkgs.nixlore.dev>
In-Reply-To: <243518@nixpkgs.nixlore.dev>
References: <243518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243518/commits/e02835447996b767529ec417cc5252b80f36f987
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra will only build for x86_64-linux implicitly, since this is a
symlinkJoin, just take the platforms from its component drvs.

See https://github.com/NixOS/nixpkgs/issues/243087.
---
 pkgs/applications/networking/cluster/temporal-cli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/temporal-cli/default.nix b/pkgs/applications/networking/cluster/temporal-cli/default.nix
index 514ae7bbbf39..c35cf14e0644 100644
--- a/pkgs/applications/networking/cluster/temporal-cli/default.nix
+++ b/pkgs/applications/networking/cluster/temporal-cli/default.nix
@@ -109,5 +109,6 @@ symlinkJoin rec {
 
   meta = metaCommon // {
     mainProgram = "temporal";
+    platforms = lib.unique (lib.concatMap (drv: drv.meta.platforms) paths);
   };
 }
