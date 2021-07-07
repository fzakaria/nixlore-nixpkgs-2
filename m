From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] ocamlPackages.resto-json: init at 0.6.1
Date: Wed, 07 Jul 2021 09:16:15 +0000
Message-ID: <129522.patch.3c8efdf4eef8@nixpkgs.nixlore.dev>
In-Reply-To: <129522@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522/commits/3c8efdf4eef840033997cd939eebc7803c37f777
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/resto/json.nix | 12 ++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/resto/json.nix

diff --git a/pkgs/development/ocaml-modules/resto/json.nix b/pkgs/development/ocaml-modules/resto/json.nix
new file mode 100644
index 000000000000..e861cac6d319
--- /dev/null
+++ b/pkgs/development/ocaml-modules/resto/json.nix
@@ -0,0 +1,12 @@
+{ lib, buildDunePackage, resto, json-data-encoding, json-data-encoding-bson }:
+
+buildDunePackage {
+  pname = "resto-json";
+  inherit (resto) src version meta useDune2 doCheck;
+
+  propagatedBuildInputs = [
+    resto
+    json-data-encoding
+    json-data-encoding-bson
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b080c2fbb70b..889d68f4892b 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1161,6 +1161,7 @@ let
 
     resto = callPackage ../development/ocaml-modules/resto { };
     resto-acl = callPackage ../development/ocaml-modules/resto/acl.nix { };
+    resto-json = callPackage ../development/ocaml-modules/resto/json.nix { };
 
     rope = callPackage ../development/ocaml-modules/rope { };
 
