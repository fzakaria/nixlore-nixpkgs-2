From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/mandoc: add package option
Date: Fri, 24 Sep 2021 15:54:27 +0000
Message-ID: <139333.patch.5f3913799cf5@nixpkgs.nixlore.dev>
In-Reply-To: <139333@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333/commits/5f3913799cf571e52f48fdb85f8c27799b089c36
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/mandoc.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
index 939f87a31784..3da60f2f8e65 100644
--- a/nixos/modules/misc/mandoc.nix
+++ b/nixos/modules/misc/mandoc.nix
@@ -1,7 +1,7 @@
 { config, lib, pkgs, ... }:
 
 let
-  makewhatis = "${lib.getBin pkgs.mandoc}/bin/makewhatis";
+  makewhatis = "${lib.getBin cfg.package}/bin/makewhatis";
 
   cfg = config.documentation.man.mandoc;
 
@@ -26,12 +26,22 @@ in {
           The first value given takes priority.
         '';
       };
+
+      package = lib.mkOption {
+        type = lib.types.package;
+        default = pkgs.mandoc;
+        defaultText = lib.literalExpression "pkgs.mandoc";
+        description = ''
+          The <literal>mandoc</literal> derivation to use. Useful to override
+          configuration options used for the package.
+        '';
+      };
     };
   };
 
   config = lib.mkIf cfg.enable {
     environment = {
-      systemPackages = [ pkgs.mandoc ];
+      systemPackages = [ cfg.package ];
 
       # tell mandoc about man pages
       etc."man.conf".text = lib.concatMapStrings (path: ''
