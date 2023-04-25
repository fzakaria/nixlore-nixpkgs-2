From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs.formats: typing for toINIWithGlobalSection
Date: Tue, 25 Apr 2023 00:50:05 +0000
Message-ID: <228051.patch.677de6823f30@nixpkgs.nixlore.dev>
In-Reply-To: <228051@nixpkgs.nixlore.dev>
References: <228051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228051/commits/677de6823f305fd37e59043c98a23ed23b8eff35
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/pkgs-lib/formats.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 15c1e674f5a7..ea53c99d82f5 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -122,9 +122,26 @@ rec {
         else
           singleIniAtom;
 
+      iniSection = attrsOf iniAtom // { description = "section of an INI file (attrset of " + iniAtom.description + ")"; };
+      iniSections = attrsOf iniSection // { description = "sections of an INI file (attrset of " + iniSection.description + ")"; };
+
+      globalIni = { ... }: {
+        options = {
+          sections = lib.mkOption {
+            type = iniSections;
+            default = {};
+            description = iniSections.description;
+          };
+          globalSection = lib.mkOption {
+            type = iniSection;
+            default = {};
+            description = "global section of an INI file (" + iniSection.description + ")";
+          };
+        };
+      };
     in
-      if withGlobalSection then attrsOf (attrsOf (either iniAtom (attrsOf iniAtom)))
-      else attrsOf (attrsOf iniAtom);
+      if withGlobalSection then types.submodule globalIni
+      else iniSections;
 
     generate = name: value:
       let
