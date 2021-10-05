From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/79] nixos/containers-next-imperative: init
Date: Tue, 05 Oct 2021 19:46:45 +0000
Message-ID: <140669.patch.8fc451ddf82d@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/8fc451ddf82d9450339f2fa7fe74ebc903c7b322
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 jobset.nix                                    |  1 +
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/containers-next-imperative.nix    | 64 +++++++++++++++++++
 .../virtualization/nixos-nspawn/default.nix   |  4 +-
 .../nixos-nspawn/nixos-nspawn.py              |  6 +-
 5 files changed, 73 insertions(+), 3 deletions(-)
 create mode 100644 nixos/tests/containers-next-imperative.nix

diff --git a/jobset.nix b/jobset.nix
index e9c05cc330d8..90e2ae2a8d01 100644
--- a/jobset.nix
+++ b/jobset.nix
@@ -11,5 +11,6 @@ in
     general = release.tests.containers-next;
     migration = release.tests.container-migration;
     activation = release.tests.containers-config-activation;
+    imperative = release.tests.containers-next-imperative;
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e47eea857b02..d035cfd969d2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -73,6 +73,7 @@ in
   collectd = handleTest ./collectd.nix {};
   consul = handleTest ./consul.nix {};
   containers-next = handleTest ./containers-next.nix {};
+  containers-next-imperative = handleTest ./containers-next-imperative.nix {};
   container-migration = handleTest ./container-migration.nix {};
   containers-config-activation = handleTest ./containers-config-activation.nix {};
   containers-bridge = handleTest ./containers-bridge.nix {};
diff --git a/nixos/tests/containers-next-imperative.nix b/nixos/tests/containers-next-imperative.nix
new file mode 100644
index 000000000000..0387ab76acec
--- /dev/null
+++ b/nixos/tests/containers-next-imperative.nix
@@ -0,0 +1,64 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "nspawn-imperative";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ma27 ];
+  };
+
+  nodes =
+    let
+      base = { config, pkgs, ... }: {
+        environment.systemPackages = [ pkgs.nixos-nspawn pkgs.jq ];
+        nix.nixPath = [ "nixpkgs=${../..}" ];
+        nix.useSandbox = false;
+        nix.binaryCaches = []; # don't try to access cache.nixos.org
+        virtualisation.memorySize = 4096;
+        virtualisation.writableStore = true;
+        system.extraDependencies = [ pkgs.hello ];
+
+        # from containers-imperative.nix
+        virtualisation.pathsInNixDB = let
+          emptyContainer = import ../lib/eval-config.nix {
+            inherit (config.nixpkgs.localSystem) system;
+            modules = lib.singleton {
+              containers.foo.config = { environment.systemPackages = [ pkgs.hello ]; };
+            };
+          };
+        in with pkgs; [
+          stdenv stdenvNoCC emptyContainer.config.containers.foo.path
+          libxslt desktop-file-utils texinfo docbook5 libxml2
+          docbook_xsl_ns xorg.lndir documentation-highlighter
+        ];
+      };
+    in {
+      imperative_and_declarative = { pkgs, ... }: {
+        imports = [ base ];
+      };
+      only_imperative = { pkgs, ... }: {
+        imports = [ base ];
+      };
+    };
+
+  testScript = ''
+    start_all()
+
+    only_imperative.wait_for_unit("multi-user.target")
+    imperative_and_declarative.wait_for_unit("multi-user.target")
+    imperative_and_declarative.wait_for_unit("machines.target")
+
+    only_imperative.succeed("test -z \"$(nixos-nspawn list)\"")
+    print(only_imperative.succeed(
+      "nixos-nspawn create foo ${pkgs.writeText "foo.nix" ''
+        {
+          config.nixpkgs = "${../..}";
+          config.config = { pkgs, ... }:
+            { environment.systemPackages = [ pkgs.hello ]; };
+        }
+      ''}"
+    ))
+
+    only_imperative.succeed("test 1 = \"$(nixos-nspawn list --json | jq 'length')\"")
+
+    only_imperative.shutdown()
+    imperative_and_declarative.shutdown()
+  '';
+})
diff --git a/pkgs/tools/virtualization/nixos-nspawn/default.nix b/pkgs/tools/virtualization/nixos-nspawn/default.nix
index 2879f4c27856..e9575b011599 100644
--- a/pkgs/tools/virtualization/nixos-nspawn/default.nix
+++ b/pkgs/tools/virtualization/nixos-nspawn/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, python3 }:
+{ stdenv, lib, python3, nixosTests }:
 
 stdenv.mkDerivation rec {
   name = "nixos-nspawn";
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
+  passthru.tests = { inherit (nixosTests) containers-next-imperative; };
+
   doCheck = true;
   checkInputs = [ python3.pkgs.flake8 ];
   checkPhase = ''
diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
index ff1020cd9a01..bb063b603b89 100755
--- a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
+++ b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
@@ -146,10 +146,10 @@ class Container:
     def dump(self):
         return {
             'kind': self.type(),
-            'state': self.machinectl_property('State', 'powered off'),
+            'state': self.__machinectl_property('State', 'powered off'),
             'name': self.name,
             'file': self.path,
-            'os': self.version()
+            'os': self.version
         }
 
     def type(self):
@@ -219,6 +219,8 @@ class Container:
         with open(f"{path}/data") as f:
             data = loads(f.read())
 
+        makedirs("/etc/systemd/nspawn")
+
         zone = "" if data['zone'] is None else f"Zone={data['zone']}"
         ephemeral = "" if not data['ephemeral'] else "Ephemeral=true"
         link_journal = "" if ephemeral != "" else "LinkJournal=guest"
