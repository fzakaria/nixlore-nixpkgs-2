From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mongodb: default to mongodb-5_0
Date: Sun, 08 May 2022 01:12:00 +0000
Message-ID: <172009.patch.393ebcd5ccb4@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009/commits/393ebcd5ccb4c900af53f9a8b3b88e46c7e8d218
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mongodb.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
index 45e4dfc35c8d..29f33fd309bd 100644
--- a/nixos/modules/services/databases/mongodb.nix
+++ b/nixos/modules/services/databases/mongodb.nix
@@ -125,8 +125,8 @@ in
      # ‘system.stateVersion’ to maintain compatibility with existing
      # systems!
      # Remember to change the default version at pkgs/top-level/all-packages.nix too between NixOS versions
-     mkDefault (if versionAtLeast config.system.stateVersion "22.05" then pkgs.mongodb-5_0
-           else if versionAtLeast config.system.stateVersion "21.11" then pkgs.mongodb-3_4
+     mkDefault (if versionAtLeast config.system.stateVersion "22.11" then pkgs.mongodb-5_0
+           else if versionAtLeast config.system.stateVersion "22.05" then pkgs.mongodb-3_4
            else throw "please set your desired package for state version ${config.system.stateVersion}");
 
     users.users.mongodb = mkIf (cfg.user == "mongodb")
