From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/57] lib/testing/matrix: matrix.*.value -> matrix.*.choice
Date: Mon, 04 Jul 2022 02:13:07 +0000
Message-ID: <180071.patch.902659e02302@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/902659e023020537ee99d79000a5f05e6075f9ac
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/matrix.nix   | 14 +++++++-------
 nixos/tests/avahi.nix          |  4 ++--
 nixos/tests/cassandra.nix      |  2 +-
 nixos/tests/hostname.nix       |  4 ++--
 nixos/tests/networking.nix     |  6 +++---
 nixos/tests/oci-containers.nix |  4 ++--
 6 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index 2d8daba999cb..a315e74a6c35 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -53,7 +53,7 @@ let
           the cookie, so we skip this choice.
         '';
       };
-      value = mkOption {
+      choice = mkOption {
         type = types.lazyAttrsOf (types.submodule (choiceModule decision.name extendModules));
       };
     };
@@ -96,7 +96,7 @@ in
         You define
 
         ```nix
-          matrix.pill.value.blue.module = { config, ... }: {
+          matrix.pill.choice.blue.module = { config, ... }: {
             defaults.networking.domain = "bed.home.lan";
           };
         ```
@@ -106,7 +106,7 @@ in
         You define
 
         ```nix
-          matrix.pill.value.red.module = { config, ... }: {
+          matrix.pill.choice.red.module = { config, ... }: {
             defaults.networking.domain = "wonderland.example.com";
           };
         ```
@@ -153,16 +153,16 @@ in
           (k: _: lib.mkOptionDefault (throw ''
             Test matrix module parameter `${k}` has not been decided yet.
             This can happen when a matrix definition references a matrix-provided
-            module parameter before its value has been decided.
+            module parameter before its choice has been decided.
 
             If you used it in a matrix.<name>.enable field, you may improve the
             ordering of decision with matrix.<name>.after.
 
-            If you used it in a matrix.<name>.value submodule, you may reference it
+            If you used it in a matrix.<name>.choice submodule, you may reference it
             by adding the module parameter to the submodule definition itself.
             For example:
 
-                matrix.foo.value.bar.module = { config, lib, ${k}, ... }: {
+                matrix.foo.choice.bar.module = { config, lib, ${k}, ... }: {
                   xyz = f ${k};
                 }
 
@@ -218,7 +218,7 @@ in
       else
         lib.recurseIntoAttrs (
           optionalAttrs (!config.minimalResult) { inherit extend; }
-          // lib.mapAttrs' (k: v: lib.nameValuePair "${nextChoice}-${k}" v.module.result) config.matrix.${nextChoice}.value
+          // lib.mapAttrs' (k: v: lib.nameValuePair "${nextChoice}-${k}" v.module.result) config.matrix.${nextChoice}.choice
         );
   };
 }
diff --git a/nixos/tests/avahi.nix b/nixos/tests/avahi.nix
index 5de173fa05d6..42c4817cc391 100644
--- a/nixos/tests/avahi.nix
+++ b/nixos/tests/avahi.nix
@@ -6,8 +6,8 @@
     maintainers = [ eelco ];
   };
 
-  matrix.variation.value.plain.module = { };
-  matrix.variation.value.networkd.module = {
+  matrix.variation.choice.plain.module = { };
+  matrix.variation.choice.networkd.module = {
     defaults.networking = {
       useNetworkd = true;
       useDHCP = false;
diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
index 461463e7d551..42929dddb4f2 100644
--- a/nixos/tests/cassandra.nix
+++ b/nixos/tests/cassandra.nix
@@ -48,7 +48,7 @@ in
     maintainers = with lib.maintainers; [ johnazoidberg ];
   };
 
-  matrix.version.value = {
+  matrix.version.choice = {
     cassandra_2_1.module = { params.testPackage = pkgs.cassandra_2_1; };
     cassandra_2_2.module = { params.testPackage = pkgs.cassandra_2_2; };
     cassandra_3_0.module = { params.testPackage = pkgs.cassandra_3_0; };
diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index b8aaf7ffb5e1..306018c7cf47 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -18,8 +18,8 @@ in
 
   name = "hostname-${fqdn}";
 
-  matrix.domain.value.explicit.module.params.domain = "adomain";
-  matrix.domain.value.implicit.module.params.domain = null;
+  matrix.domain.choice.explicit.module.params.domain = "adomain";
+  matrix.domain.choice.implicit.module.params.domain = null;
 
   nodes.machine = { lib, pkgs, ... }: {
     networking.hostName = hostName;
diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 76920fbc598f..2b835acc9647 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -71,13 +71,13 @@ in {
   defaults.networking.useNetworkd = lib.mkForce networkd;
   name = "networking-${testcase}-${implementation}";
 
-  matrix.implementation.value.networkd.module = { ... }: {
+  matrix.implementation.choice.networkd.module = { ... }: {
     _module.args.networkd = true;
   };
-  matrix.implementation.value.scripted.module = { ... }: {
+  matrix.implementation.choice.scripted.module = { ... }: {
     _module.args.networkd = false;
   };
-  matrix.testcase.value = {
+  matrix.testcase.choice = {
     loopback.module = {
       nodes.client = { pkgs, ... }: {
         networking.useDHCP = false;
diff --git a/nixos/tests/oci-containers.nix b/nixos/tests/oci-containers.nix
index 0a2594e3f181..a4cf220266cd 100644
--- a/nixos/tests/oci-containers.nix
+++ b/nixos/tests/oci-containers.nix
@@ -6,8 +6,8 @@
     maintainers = with lib.maintainers; [ adisbladis benley ] ++ lib.teams.serokell.members;
   };
 
-  matrix.backend.value.docker.module = {};
-  matrix.backend.value.podman.module = {};
+  matrix.backend.choice.docker.module = {};
+  matrix.backend.choice.podman.module = {};
 
   nodes = {
     ${backend} = { pkgs, ... }: {
