From: "Gabriel Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Don't `createHome` for the `hydra` user
Date: Sun, 24 Jan 2021 21:44:15 +0000
Message-ID: <110722.patch.9a79d75fc2ff@nixpkgs.nixlore.dev>
In-Reply-To: <110722@nixpkgs.nixlore.dev>
References: <110722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110722/commits/9a79d75fc2ff6c958cd3879d139060a46b859edb
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… since `hydra-init` already takes care of creating `/var/lib/hydra`,
which is `hydra`'s home directory

Fixes https://github.com/NixOS/nixpkgs/issues/109481
---
 nixos/modules/services/continuous-integration/hydra/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 252ca17006da..98e791797a75 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -231,7 +231,6 @@ in
     users.users.hydra =
       { description = "Hydra";
         group = "hydra";
-        createHome = true;
         home = baseDir;
         useDefaultShell = true;
         uid = config.ids.uids.hydra;
