From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/35] nixos/testing: Remove params
Date: Mon, 06 Jun 2022 14:17:11 +0000
Message-ID: <176557.patch.84b5e9615665@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/84b5e96156653fff9443b6c35cc93a016ab7d562
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is quite redundant.
---
 .../coding-conventions.chapter.md             |  2 +-
 .../writing-nixos-tests.section.md            | 12 +++++------
 nixos/lib/testing/default.nix                 |  1 -
 nixos/lib/testing/params.nix                  | 21 -------------------
 nixos/tests/cassandra.nix                     | 20 +++++++++---------
 nixos/tests/hostname.nix                      |  7 +++----
 nixos/tests/networking.nix                    |  2 +-
 pkgs/servers/nosql/cassandra/generic.nix      |  2 +-
 8 files changed, 22 insertions(+), 45 deletions(-)
 delete mode 100644 nixos/lib/testing/params.nix

diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
index c81a4bf175c1..4690e81fa066 100644
--- a/doc/contributing/coding-conventions.chapter.md
+++ b/doc/contributing/coding-conventions.chapter.md
@@ -698,7 +698,7 @@ stdenv.mkDerivation (finalAttrs: {
       # 3. We don't need to parameterize the package.
       matrix.version.enable = false;
       # 4. We set the correct package ourselves instead.
-      params.testPackage = finalAttrs.finalPackage;
+      _module.args.testPackage = finalAttrs.finalPackage;
     };
   };
 
diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 3780a01cd35c..6727070df397 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -527,21 +527,21 @@ However, some variations aren't simply parametric, but require specific configur
 This can be added in the `module` option:
 
 ```nix
-{ lib, params, ... }: {
-  matrix.backend.choice.smtp.module = { params, ... }: {
+{ lib, setup, ... }: {
+  matrix.backend.choice.smtp.module = { ... }: {
     defaults.services.foo.backend = "smtp";
     nodes.smtpserver = { … };
-    params.setup = "";
+    _module.args.setup = "";
   };
-  matrix.backend.choice.rest.module = { params, ... }: {
-    params.setup = ''
+  matrix.backend.choice.rest.module = { ... }: {
+    _module.args.setup = ''
       # extra setup for the rest backend
     '';
   };
 
   nodes = …;
   testScript = ''
-    ${params.setup}
+    ${setup}
     # …
   '';
 }
diff --git a/nixos/lib/testing/default.nix b/nixos/lib/testing/default.nix
index ee9fec9e07c9..7b676ed4591b 100644
--- a/nixos/lib/testing/default.nix
+++ b/nixos/lib/testing/default.nix
@@ -14,7 +14,6 @@ let
     ./name.nix
     ./network.nix
     ./nodes.nix
-    ./params.nix
     ./pkgs.nix
     ./run.nix
     ./testScript.nix
diff --git a/nixos/lib/testing/params.nix b/nixos/lib/testing/params.nix
deleted file mode 100644
index 896c747b0da7..000000000000
--- a/nixos/lib/testing/params.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ config, lib, ... }:
-let
-  inherit (lib) mkOption types;
-in
-{
-  options = {
-    params = mkOption {
-      description = ''
-        A namespace for ad-hoc definitions that you can override in options
-        such as `interactive` and `matrix.<choice>.values.<name>.module`.
-
-        These definitions are available in the `params` module argument.
-      '';
-      type = types.lazyAttrsOf types.raw;
-      default = {};
-    };
-  };
-  config = {
-    _module.args.params = config.params;
-  };
-}
diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
index 42929dddb4f2..1952f11e012d 100644
--- a/nixos/tests/cassandra.nix
+++ b/nixos/tests/cassandra.nix
@@ -1,8 +1,8 @@
-{ pkgs, lib, params, ... }:
+{ pkgs, lib, testPackage, ... }:
 let
   clusterName = "NixOS Automated-Test Cluster";
 
-  testRemoteAuth = lib.versionAtLeast params.testPackage.version "3.11";
+  testRemoteAuth = lib.versionAtLeast testPackage.version "3.11";
   jmxRoles = [{ username = "me"; password = "password"; }];
   jmxRolesFile = ./cassandra-jmx-roles;
   jmxAuthArgs = "-u ${(builtins.elemAt jmxRoles 0).username} -pw ${(builtins.elemAt jmxRoles 0).password}";
@@ -43,21 +43,21 @@ let
 
 in
 {
-  name = "cassandra-${params.testPackage.version}";
+  name = "cassandra-${testPackage.version}";
   meta = {
     maintainers = with lib.maintainers; [ johnazoidberg ];
   };
 
   matrix.version.choice = {
-    cassandra_2_1.module = { params.testPackage = pkgs.cassandra_2_1; };
-    cassandra_2_2.module = { params.testPackage = pkgs.cassandra_2_2; };
-    cassandra_3_0.module = { params.testPackage = pkgs.cassandra_3_0; };
-    cassandra_3_11.module = { params.testPackage = pkgs.cassandra_3_11; };
+    cassandra_2_1.module = { _module.args.testPackage = pkgs.cassandra_2_1; };
+    cassandra_2_2.module = { _module.args.testPackage = pkgs.cassandra_2_2; };
+    cassandra_3_0.module = { _module.args.testPackage = pkgs.cassandra_3_0; };
+    cassandra_3_11.module = { _module.args.testPackage = pkgs.cassandra_3_11; };
   };
 
   defaults = {
-    services.cassandra.package = params.testPackage;
-    environment.systemPackages = [ params.testPackage ];
+    services.cassandra.package = testPackage;
+    environment.systemPackages = [ testPackage ];
   };
 
   nodes = {
@@ -138,6 +138,6 @@ in
   '';
 
   passthru = {
-    inherit (params) testPackage;
+    inherit testPackage;
   };
 }
diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 306018c7cf47..01376e946595 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -1,7 +1,6 @@
-test@{ config, lib, params, ... }:
+test@{ config, lib, domain, ... }:
 let
   inherit (lib) optionalString mkOption;
-  inherit (params) domain;
   hostName = "ahost";
   fqdnOrNull = if domain == null then null else fqdn;
   fqdn = hostName + (optionalString (domain != null) ".${domain}");
@@ -18,8 +17,8 @@ in
 
   name = "hostname-${fqdn}";
 
-  matrix.domain.choice.explicit.module.params.domain = "adomain";
-  matrix.domain.choice.implicit.module.params.domain = null;
+  matrix.domain.choice.explicit.module._module.args.domain = "adomain";
+  matrix.domain.choice.implicit.module._module.args.domain = null;
 
   nodes.machine = { lib, pkgs, ... }: {
     networking.hostName = hostName;
diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 07f33a1bd3e6..9876044d2b37 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -1,4 +1,4 @@
-{ config, lib, params, pkgs, networkd, testcase, implementation, ... }:
+{ config, lib, pkgs, networkd, testcase, implementation, ... }:
 
 with lib;
 
diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index afdbd887e4d2..8f0a15d9e6a4 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       nixos = nixosTests.cassandra.extend {
         matrix.version.enable = false;
-        params.testPackage = finalAttrs.finalPackage;
+        _module.args.testPackage = finalAttrs.finalPackage;
       };
     };
 
