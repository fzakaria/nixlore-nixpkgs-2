From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] Improve the description of the module
Date: Sun, 30 Apr 2023 09:11:55 +0000
Message-ID: <229085.patch.b08f574a69d6@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/b08f574a69d64baa24e6025bcc762dca06c4e837
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/flake-auto-upgrade.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
index 3bf30c332cfd..a652e2d75976 100644
--- a/nixos/modules/tasks/flake-auto-upgrade.nix
+++ b/nixos/modules/tasks/flake-auto-upgrade.nix
@@ -117,7 +117,12 @@ in {
 
     services.flakeAutoUpgrade = mkOption {
 
-      description = "Enables a systemd timer to automatically update a flake and build it.";
+      description = ''
+         Adding a systemd timer to automatically update a flake
+         from a given branch on a given remote and build it.
+         After the build the updated flake will be pushed to a given
+         branch of the remote.
+      '';
       default = { };
       type = types.attrsOf (types.submodule (
 
