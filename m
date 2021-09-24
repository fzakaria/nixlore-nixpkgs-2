From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/man-db: add package option
Date: Fri, 24 Sep 2021 15:54:26 +0000
Message-ID: <139333.patch.f8a6d105f72e@nixpkgs.nixlore.dev>
In-Reply-To: <139333@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333/commits/f8a6d105f72e7a109b10ef39b789c82ac850bc51
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/man-db.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
index 94898504b3f7..8bd329bc4e0c 100644
--- a/nixos/modules/misc/man-db.nix
+++ b/nixos/modules/misc/man-db.nix
@@ -31,6 +31,16 @@ in
           Advanced users can make this a content-addressed derivation to save a few rebuilds.
         '';
       };
+
+      package = lib.mkOption {
+        type = lib.types.package;
+        default = pkgs.man-db;
+        defaultText = lib.literalExpression "pkgs.man-db";
+        description = ''
+          The <literal>man-db</literal> derivation to use. Useful to override
+          configuration options used for the package.
+        '';
+      };
     };
   };
 
@@ -39,12 +49,12 @@ in
   ];
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.man-db ];
+    environment.systemPackages = [ cfg.package ];
     environment.etc."man_db.conf".text =
       let
         manualCache = pkgs.runCommandLocal "man-cache" { } ''
           echo "MANDB_MAP ${cfg.manualPages}/share/man $out" > man.conf
-          ${pkgs.man-db}/bin/mandb -C man.conf -psc >/dev/null 2>&1
+          ${cfg.package}/bin/mandb -C man.conf -psc >/dev/null 2>&1
         '';
       in
       ''
