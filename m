From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] ocamlPackages.resto-directory: init at 0.6.1
Date: Wed, 07 Jul 2021 09:16:16 +0000
Message-ID: <129522.patch.6520c1dfaca6@nixpkgs.nixlore.dev>
In-Reply-To: <129522@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522/commits/6520c1dfaca6ba775da0ffef2de47f58f8a4065f
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/resto/directory.nix | 12 ++++++++++++
 pkgs/top-level/ocaml-packages.nix                  |  1 +
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/resto/directory.nix

diff --git a/pkgs/development/ocaml-modules/resto/directory.nix b/pkgs/development/ocaml-modules/resto/directory.nix
new file mode 100644
index 000000000000..6c545d63097a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/resto/directory.nix
@@ -0,0 +1,12 @@
+{ lib, buildDunePackage, resto, resto-json, lwt }:
+
+buildDunePackage {
+  pname = "resto-directory";
+  inherit (resto) src version meta useDune2 doCheck;
+
+  propagatedBuildInputs = [
+    resto
+    resto-json
+    lwt
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 889d68f4892b..7435f27f5500 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1161,6 +1161,7 @@ let
 
     resto = callPackage ../development/ocaml-modules/resto { };
     resto-acl = callPackage ../development/ocaml-modules/resto/acl.nix { };
+    resto-directory = callPackage ../development/ocaml-modules/resto/directory.nix { };
     resto-json = callPackage ../development/ocaml-modules/resto/json.nix { };
 
     rope = callPackage ../development/ocaml-modules/rope { };
