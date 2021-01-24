From: "Gabriel Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Document why we don't enable createHome
Date: Sun, 24 Jan 2021 21:44:16 +0000
Message-ID: <110722.patch.6f298e14a591@nixpkgs.nixlore.dev>
In-Reply-To: <110722@nixpkgs.nixlore.dev>
References: <110722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110722/commits/6f298e14a59164cc208b0b3132d829794d3aeb5e
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cole Helbling <cole.e.helbling@outlook.com>
---
 nixos/modules/services/continuous-integration/hydra/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 98e791797a75..887a0cbf9a7a 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -231,6 +231,7 @@ in
     users.users.hydra =
       { description = "Hydra";
         group = "hydra";
+        # We don't enable `createHome` here because the creation of the home directory is handled by the hydra-init service below.
         home = baseDir;
         useDefaultShell = true;
         uid = config.ids.uids.hydra;
