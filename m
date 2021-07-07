From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] ocamlPackages.ezresto: init at 0.6.1
Date: Wed, 07 Jul 2021 09:16:18 +0000
Message-ID: <129522.patch.6190a793f969@nixpkgs.nixlore.dev>
In-Reply-To: <129522@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522/commits/6190a793f96906e260dd242f0ba982b2e6b95f64
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/resto/ezresto.nix | 16 ++++++++++++++++
 pkgs/top-level/ocaml-packages.nix                |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/resto/ezresto.nix

diff --git a/pkgs/development/ocaml-modules/resto/ezresto.nix b/pkgs/development/ocaml-modules/resto/ezresto.nix
new file mode 100644
index 000000000000..12f2045ddfb9
--- /dev/null
+++ b/pkgs/development/ocaml-modules/resto/ezresto.nix
@@ -0,0 +1,16 @@
+{ lib, buildDunePackage, resto, resto-json, uri, lwt }:
+
+buildDunePackage {
+  pname = "ezresto";
+  inherit (resto) src version meta useDune2 doCheck;
+
+  propagatedBuildInputs = [
+    uri
+    resto
+    resto-json
+  ];
+
+  checkInputs = [
+    lwt
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ee059e3e0de0..ee5b3c342124 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1159,6 +1159,8 @@ let
 
     reason-native = lib.recurseIntoAttrs (callPackage ../development/ocaml-modules/reason-native { });
 
+    ezresto = callPackage ../development/ocaml-modules/resto/ezresto.nix { };
+
     resto = callPackage ../development/ocaml-modules/resto { };
     resto-acl = callPackage ../development/ocaml-modules/resto/acl.nix { };
     resto-cohttp = callPackage ../development/ocaml-modules/resto/cohttp.nix { };
