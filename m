From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Flatten the devShell derivation
Date: Sun, 18 Dec 2022 17:44:31 +0000
Message-ID: <206728.patch.628563aa5763@nixpkgs.nixlore.dev>
In-Reply-To: <206728@nixpkgs.nixlore.dev>
References: <206728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206728/commits/628563aa57633027542c13cd4f3c1a8a2c064fe7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/devShell.nix | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/stdenv/devShell.nix b/pkgs/stdenv/devShell.nix
index 8b233c8546a9..4cbaf1751253 100644
--- a/pkgs/stdenv/devShell.nix
+++ b/pkgs/stdenv/devShell.nix
@@ -7,17 +7,24 @@ assert drv?drvPath && drv.type or null == "derivation";
 # TODO: fork and improve nix-shell logic
 (pkgs.buildPackages.writeScriptBin "devShell" ''
   #!${pkgs.buildPackages.runtimeShell}
-  ${pkgs.buildPackages.nix}/bin/nix-shell ${builtins.unsafeDiscardOutputDependency drv.drvPath}
-'').overrideAttrs (finalAttrs: prevAttrs: {
-  passthru = prevAttrs.passthru or {} // {
-    shellData = pkgs.runCommandLocal "devShell-data" {
-      # inputDerivation can only produce one file without breaking back compat
-      # hence, we only use its implementation and improve its interface.
-      # TODO: expose the structured attrs files?
-      inherit (drv) inputDerivation;
-    } ''
-      mkdir $out
-      cp $inputDerivation $out/environment.sh
-    '';
-  };
+
+  # TODO replicate in bash
+  exec ${pkgs.buildPackages.nix}/bin/nix-shell ${builtins.unsafeDiscardOutputDependency drv.drvPath}
+
+'').overrideAttrs (prevAttrs: {
+  buildCommand = ''
+    # Write the bin/devShell command
+    ${prevAttrs.buildCommand}
+    mkdir -p $out
+
+    # environment.sh exposes the environment, but no bash functions
+    cp $inputDerivation $out/environment.sh
+
+    # TODO implement this and use it in the devShell command
+    #      should this have a different name?
+    # setup.sh loads the derivation-like environment variables and stdenv/setup.sh
+    echo '# TODO' >$out/setup.sh
+  '';
+  # TODO not sure if these must be equal; may want to reimplement this, maybe?
+  inherit (drv) inputDerivation;
 })
