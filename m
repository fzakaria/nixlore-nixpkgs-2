From: "Luca Fulchir" <luca@fulchir.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Dendrite: Let the user select a custom pkg
Date: Wed, 02 Nov 2022 23:03:03 +0000
Message-ID: <199247.patch.3f5e617f1d43@nixpkgs.nixlore.dev>
In-Reply-To: <199247@nixpkgs.nixlore.dev>
References: <199247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199247/commits/3f5e617f1d4325395575015dfe8a48e00838eac8
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Selecting the package is useful for unstable testing and custom patches

Signed-off-by: Luca Fulchir <luca@fulchir.it>
---
 nixos/modules/services/matrix/dendrite.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/matrix/dendrite.nix b/nixos/modules/services/matrix/dendrite.nix
index a5fea3da4844..33c1848a6362 100644
--- a/nixos/modules/services/matrix/dendrite.nix
+++ b/nixos/modules/services/matrix/dendrite.nix
@@ -8,6 +8,12 @@ in
 {
   options.services.dendrite = {
     enable = lib.mkEnableOption (lib.mdDoc "matrix.org dendrite");
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.dendrite;
+      defaultText = lib.literalExpression "pkgs.dendrite";
+      description = lib.mdDoc "Which Dendrite package to use.";
+    };
     httpPort = lib.mkOption {
       type = lib.types.nullOr lib.types.port;
       default = 8008;
