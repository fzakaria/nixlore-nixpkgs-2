From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/sane: add `sane-wrap` helper
Date: Tue, 07 Sep 2021 20:55:49 +0000
Message-ID: <137028.patch.e4d9e15b13b5@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028/commits/e4d9e15b13b527ead8b816ab0002dac0f5e15482
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more predictable than setting the sessionVariables as
configuration changes are applied immediately after rebuild, and
not after a relog.
---
 nixos/modules/services/hardware/sane.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index bd596f356dba..36438e3df00b 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -36,6 +36,17 @@ let
     scanSnapDriversPackage = config.hardware.sane.drivers.scanSnap.package;
   };
 
+  # We no longer expose `env` in the system sessionVariables, so
+  # we'll need a way for users to run SANE-depending programs (xsane, etc)
+  # with the correct environment.
+  wrapHelper = pkgs.writeScriptBin "sane-wrap" ''
+    ${
+      concatStringsSep "\n"
+        (mapAttrsToList (name: value: ''export ${name}="${value}"'') env)
+    }
+
+    exec $@
+  '';
 
   wrappedPkg = pkgs.runCommand "sane-backends-wrapper"
     {
@@ -59,7 +70,7 @@ let
   baseDerivs = [ netConf ]
     ++ optional config.services.saned.enable sanedConf
     ++ config.hardware.sane.extraBackends;
-  derivsToInstall = baseDerivs ++ (singleton wrappedPkg);
+  derivsToInstall = baseDerivs ++ [ wrappedPkg wrapHelper ];
 
   enabled = config.hardware.sane.enable || config.services.saned.enable;
 
