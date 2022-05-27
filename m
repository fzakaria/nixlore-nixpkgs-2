From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/knot: use types.secretFile for secret files
Date: Fri, 27 May 2022 17:31:35 +0000
Message-ID: <174978.patch.67e17c736ea0@nixpkgs.nixlore.dev>
In-Reply-To: <174978@nixpkgs.nixlore.dev>
References: <174978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174978/commits/67e17c736ea06c1648683c3995cd97b49b968ab5
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/knot.nix | 2 +-
 nixos/tests/knot.nix                       | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
index a58a03997b3b..a52a792b9c01 100644
--- a/nixos/modules/services/networking/knot.nix
+++ b/nixos/modules/services/networking/knot.nix
@@ -48,7 +48,7 @@ in {
       };
 
       keyFiles = mkOption {
-        type = types.listOf types.path;
+        type = types.listOf types.secretFile;
         default = [];
         description = ''
           A list of files containing additional configuration
diff --git a/nixos/tests/knot.nix b/nixos/tests/knot.nix
index 203fd03fac26..f38112ac4cfe 100644
--- a/nixos/tests/knot.nix
+++ b/nixos/tests/knot.nix
@@ -29,12 +29,12 @@ let
     paths = [ exampleZone delegatedZone ];
   };
   # DO NOT USE pkgs.writeText IN PRODUCTION. This put secrets in the nix store!
-  tsigFile = pkgs.writeText "tsig.conf" ''
+  tsigFile = lib.types.secretFile.makeWorldReadable (pkgs.writeText "tsig.conf" ''
     key:
       - id: slave_key
         algorithm: hmac-sha256
         secret: zOYgOgnzx3TGe5J5I/0kxd7gTcxXhLYMEq3Ek3fY37s=
-  '';
+  '');
 in {
   name = "knot";
   meta = with pkgs.lib.maintainers; {
