From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] apptainer-overriden-nixos,singularity-overriden-nixos: init
Date: Mon, 07 Feb 2022 16:20:39 +0000
Message-ID: <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486/commits/d35f5c2695ee27e69229b870e74b7fb0c5e976e8
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/singularity/packages.nix   | 28 +++++++++++++++++--
 pkgs/top-level/all-packages.nix               |  5 +++-
 2 files changed, 30 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
index c0f0d79d43f7..06c8c4fcc0da 100644
--- a/pkgs/applications/virtualization/singularity/packages.nix
+++ b/pkgs/applications/virtualization/singularity/packages.nix
@@ -1,9 +1,9 @@
 { callPackage
 , fetchFromGitHub
+, nixos
 , conmon
 }:
-
-{
+let
   apptainer = callPackage
     (import ./generic.nix rec {
       pname = "apptainer";
@@ -67,4 +67,28 @@
     {
       defaultToSuid = true;
     };
+
+  genOverridenNixos = package: packageName: (nixos {
+    programs.singularity = {
+      enable = true;
+      inherit package;
+    };
+  }).config.programs.singularity.packageOverriden.overrideAttrs (oldAttrs: {
+    meta = oldAttrs.meta // {
+      description = "";
+      longDescription = ''
+        This package produces identical store derivations to `pkgs.${packageName}`
+        overriden and installed by the NixOS module `programs.singularity`
+        with default configuration.
+
+        This is for binary substitutes only. Use pkgs.${packageName} instead.
+      '';
+    };
+  });
+in
+{
+  inherit apptainer singularity;
+
+  apptainer-overriden-nixos = genOverridenNixos apptainer "apptainer";
+  singularity-overriden-nixos = genOverridenNixos singularity "singularity";
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0aa674ac8f5..c599f7f51059 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30198,7 +30198,10 @@ with pkgs;
 
   inherit (callPackage ../applications/virtualization/singularity/packages.nix { })
     apptainer
-    singularity;
+    singularity
+    apptainer-overriden-nixos
+    singularity-overriden-nixos
+    ;
 
   skate = callPackage ../applications/misc/skate { };
 
