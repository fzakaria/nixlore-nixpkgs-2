From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] services/matrix-synapse-diskspace-janitor: fix fresh state init
Date: Sat, 25 Feb 2023 02:59:48 +0000
Message-ID: <218145.patch.65f5a4917e21@nixpkgs.nixlore.dev>
In-Reply-To: <218145@nixpkgs.nixlore.dev>
References: <218145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218145/commits/65f5a4917e21c4f0e6a65198cb76de7876f4e17d
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/synapse-diskspace-janitor.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/synapse-diskspace-janitor.nix b/nixos/modules/services/matrix/synapse-diskspace-janitor.nix
index b10d809eb06c..f676a49d28d3 100644
--- a/nixos/modules/services/matrix/synapse-diskspace-janitor.nix
+++ b/nixos/modules/services/matrix/synapse-diskspace-janitor.nix
@@ -70,7 +70,7 @@ in
         ''}
 
         ln -fs "${configFile}" config.json
-        rm frontend; ln -fs "${cfg.package.src}/frontend" frontend
+        rm frontend || ln -fs "${cfg.package.src}/frontend" frontend
         exec ${cfg.package}/bin/matrix-synapse-diskspace-janitor
       '';
 
