From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] ocamlPackages.resto-acl: init at 0.6.1
Date: Wed, 07 Jul 2021 09:16:14 +0000
Message-ID: <129522.patch.50b5fa51441d@nixpkgs.nixlore.dev>
In-Reply-To: <129522@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522/commits/50b5fa51441d333e7c7eb67dab43c30525ec139e
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/resto/acl.nix | 11 +++++++++++
 pkgs/top-level/ocaml-packages.nix            |  1 +
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/resto/acl.nix

diff --git a/pkgs/development/ocaml-modules/resto/acl.nix b/pkgs/development/ocaml-modules/resto/acl.nix
new file mode 100644
index 000000000000..623da2144b35
--- /dev/null
+++ b/pkgs/development/ocaml-modules/resto/acl.nix
@@ -0,0 +1,11 @@
+{ lib, buildDunePackage, resto, uri }:
+
+buildDunePackage {
+  pname = "resto-acl";
+  inherit (resto) src version meta useDune2 doCheck;
+
+  propagatedBuildInputs = [
+    resto
+    uri
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index cbe4a89f17a1..b080c2fbb70b 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1160,6 +1160,7 @@ let
     reason-native = lib.recurseIntoAttrs (callPackage ../development/ocaml-modules/reason-native { });
 
     resto = callPackage ../development/ocaml-modules/resto { };
+    resto-acl = callPackage ../development/ocaml-modules/resto/acl.nix { };
 
     rope = callPackage ../development/ocaml-modules/rope { };
 
