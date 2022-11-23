From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/release-small: build unoptimized nixpkgs
Date: Wed, 23 Nov 2022 14:03:13 +0000
Message-ID: <202526.patch.c11ecb6a0fd3@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526/commits/c11ecb6a0fd30d89b8a2deda9462d72d48a9d83e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-small.nix | 41 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index deb428d1bec0..bb5b623a792b 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -25,6 +25,22 @@ let
     nixpkgs = nixpkgsSrc;
   }) [ "unstable" ];
 
+  nixpkgs-unoptimised' = builtins.removeAttrs (import ../pkgs/top-level/release.nix {
+    inherit supportedSystems;
+    nixpkgs = nixpkgsSrc;
+    # default value plus empty gcc.arch/gcc.tune
+    nixpkgsArgs = {
+      config = {
+        allowUnfree = false;
+        gcc = {
+          arch = null;
+          tune = null;
+        };
+        inHydra = true;
+      };
+    };
+  }) [ "unstable" ];
+
 in rec {
 
   nixos = {
@@ -85,6 +101,31 @@ in rec {
       vim;
   };
 
+  nixpkgs-unoptimised = {
+    inherit (nixpkgs-unoptimised')
+      apacheHttpd
+      cmake
+      cryptsetup
+      emacs
+      gettext
+      git
+      imagemagick
+      jdk
+      linux
+      mariadb
+      nginx
+      nodejs
+      openssh
+      php
+      postgresql
+      python
+      rsyslog
+      stdenv
+      subversion
+      tarball
+      vim;
+  };
+
   tested = let
     onSupported = x: map (system: "${x}.${system}") supportedSystems;
     onSystems = systems: x: map (system: "${x}.${system}")
