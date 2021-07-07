From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] ocamlPackages.resto-cohttp: init at 0.6.1
Date: Wed, 07 Jul 2021 09:16:17 +0000
Message-ID: <129522.patch.a884cb351241@nixpkgs.nixlore.dev>
In-Reply-To: <129522@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522/commits/a884cb351241ce4158d9e44f62a8dcc7d206e821
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/resto/cohttp.nix | 15 +++++++++++++++
 pkgs/top-level/ocaml-packages.nix               |  1 +
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/resto/cohttp.nix

diff --git a/pkgs/development/ocaml-modules/resto/cohttp.nix b/pkgs/development/ocaml-modules/resto/cohttp.nix
new file mode 100644
index 000000000000..131a2208900c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/resto/cohttp.nix
@@ -0,0 +1,15 @@
+{ lib, buildDunePackage, resto, resto-directory, cohttp-lwt, resto-acl, }:
+
+buildDunePackage {
+  pname = "resto-cohttp";
+  inherit (resto) src version meta useDune2 doCheck;
+
+  propagatedBuildInputs = [
+    resto-directory
+    cohttp-lwt
+  ];
+
+  checkInputs = [
+    resto-acl
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 7435f27f5500..ee059e3e0de0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1161,6 +1161,7 @@ let
 
     resto = callPackage ../development/ocaml-modules/resto { };
     resto-acl = callPackage ../development/ocaml-modules/resto/acl.nix { };
+    resto-cohttp = callPackage ../development/ocaml-modules/resto/cohttp.nix { };
     resto-directory = callPackage ../development/ocaml-modules/resto/directory.nix { };
     resto-json = callPackage ../development/ocaml-modules/resto/json.nix { };
 
