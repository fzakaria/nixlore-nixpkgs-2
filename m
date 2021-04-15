From: "Felix Tenley" <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etebase-server: set users.users.etebase-server.isSystemUser
Date: Thu, 15 Apr 2021 18:34:13 +0000
Message-ID: <119556.patch.c97f1b11425c@nixpkgs.nixlore.dev>
In-Reply-To: <119556@nixpkgs.nixlore.dev>
References: <119556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119556/commits/c97f1b11425cf0efe14a8432fec90b5bab17070c
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- setting users.users.name.{isSystemUser,isNormalUser} is required since
  #115332
---
 nixos/modules/services/misc/etebase-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
index 31e0952b5b98..32a5a3ad8bd4 100644
--- a/nixos/modules/services/misc/etebase-server.nix
+++ b/nixos/modules/services/misc/etebase-server.nix
@@ -211,6 +211,7 @@ in
 
     users = optionalAttrs (cfg.user == defaultUser) {
       users.${defaultUser} = {
+        isSystemUser = true;
         group = defaultUser;
         home = cfg.dataDir;
       };
