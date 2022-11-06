From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mod,fix: nixpkgs - if pkgs option is defined, pass on its config
Date: Sun, 06 Nov 2022 23:28:02 +0000
Message-ID: <199926.patch.e24759730099@nixpkgs.nixlore.dev>
In-Reply-To: <199926@nixpkgs.nixlore.dev>
References: <199926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199926/commits/e247597300993f303dd69609de0c635e554a3a16
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/nixpkgs.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 00460a88d86c..1bb9d345d940 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -167,7 +167,9 @@ in
         details, see the Nixpkgs documentation.)  It allows you to set
         package configuration options.
 
-        Ignored when `nixpkgs.pkgs` is set.
+        If `nixpkgs.pkgs` is set: merges `nixpkgs.pkgs.config` for
+        consumption by the module system, but doesn't re-import
+        `nixpkgs.pkgs` with the module-modified config.
       '';
     };
 
@@ -345,6 +347,11 @@ in
       pkgs = finalPkgs.__splicedPackages;
     };
 
+    # pass along the pkgs.config, if pkgs is defined
+    # don't set as defaults so that it is merged with
+    # other values set by the module system
+    nixpkgs.config = if opt.pkgs.isDefined then cfg.pkgs.config else {};
+
     assertions = [
       (
         let
