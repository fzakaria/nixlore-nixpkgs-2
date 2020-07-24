From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] Works
Date: Fri, 24 Jul 2020 16:25:59 +0000
Message-ID: <93777.patch.4d6d61bc480d@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777/commits/4d6d61bc480d883db06ede6e62e54627198b88ec
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/matrix-corporal.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
index e9b2178e3023..2f3e0dea2c13 100644
--- a/nixos/modules/services/misc/matrix-corporal.nix
+++ b/nixos/modules/services/misc/matrix-corporal.nix
@@ -16,7 +16,7 @@ in
     settings = lib.mkOption {
       default = {};
       type = lib.types.submodule {
-        config._module.fallbackType = format.type;
+        freeformType = format.type;
 
         options.Matrix.HomeserverDomainName = lib.mkOption {
           type = lib.types.str;
@@ -80,7 +80,7 @@ in
       Matrix.TimeoutMilliseconds = lib.mkDefault 45000;
       Reconciliation.RetryIntervalMilliseconds = lib.mkDefault 30000;
       HttpGateway.TimeoutMilliseconds = lib.mkDefault cfg.settings.Matrix.TimeoutMilliseconds;
-      HttpApi.TimeoutMilliseconds = lib.mkDefault 10000;
+      HttpApi.TimeoutMilliseconds = lib.mkDefault 15000;
     };
 
     systemd.services.matrix-corporal = {
