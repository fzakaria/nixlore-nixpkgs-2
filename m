From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] ocamlPackages.ezresto-directory: init at 0.6.1
Date: Wed, 07 Jul 2021 09:16:19 +0000
Message-ID: <129522.patch.9e08bfcdb3fb@nixpkgs.nixlore.dev>
In-Reply-To: <129522@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522/commits/9e08bfcdb3fbb9b5574cc6c39e6f9ad73a299fb4
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/resto/ezresto-directory.nix   | 17 +++++++++++++++++
 pkgs/top-level/ocaml-packages.nix               |  1 +
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/resto/ezresto-directory.nix

diff --git a/pkgs/development/ocaml-modules/resto/ezresto-directory.nix b/pkgs/development/ocaml-modules/resto/ezresto-directory.nix
new file mode 100644
index 000000000000..1696d4984432
--- /dev/null
+++ b/pkgs/development/ocaml-modules/resto/ezresto-directory.nix
@@ -0,0 +1,17 @@
+{ lib, buildDunePackage, resto, resto-acl, resto-directory, ezresto, lwt }:
+
+buildDunePackage {
+  pname = "ezresto-directory";
+  inherit (resto) src version meta useDune2 doCheck;
+
+  propagatedBuildInputs = [
+    ezresto
+    resto-directory
+    resto
+    lwt
+  ];
+
+  checkInputs = [
+    resto-acl
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ee5b3c342124..e17e9017c937 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1160,6 +1160,7 @@ let
     reason-native = lib.recurseIntoAttrs (callPackage ../development/ocaml-modules/reason-native { });
 
     ezresto = callPackage ../development/ocaml-modules/resto/ezresto.nix { };
+    ezresto-directory = callPackage ../development/ocaml-modules/resto/ezresto-directory.nix { };
 
     resto = callPackage ../development/ocaml-modules/resto { };
     resto-acl = callPackage ../development/ocaml-modules/resto/acl.nix { };
