From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.cstruct-async: init 6.0.0
Date: Mon, 07 Jun 2021 19:53:32 +0000
Message-ID: <126116.patch.058a2b0dec27@nixpkgs.nixlore.dev>
In-Reply-To: <126116@nixpkgs.nixlore.dev>
References: <126116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126116/commits/058a2b0dec2776f6b8e33c6295c566ca1957cf04
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cstruct/async.nix | 11 +++++++++++
 pkgs/top-level/ocaml-packages.nix                |  2 ++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cstruct/async.nix

diff --git a/pkgs/development/ocaml-modules/cstruct/async.nix b/pkgs/development/ocaml-modules/cstruct/async.nix
new file mode 100644
index 000000000000..579f12776c08
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cstruct/async.nix
@@ -0,0 +1,11 @@
+{ lib, buildDunePackage, cstruct, async_unix }:
+
+buildDunePackage rec {
+  pname = "cstruct-async";
+  inherit (cstruct) src version meta useDune2;
+
+  propagatedBuildInputs = [
+    async_unix
+    cstruct
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 92894bf7a3bb..520e95a66395 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -218,6 +218,8 @@ let
       then callPackage ../development/ocaml-modules/cstruct {}
       else callPackage ../development/ocaml-modules/cstruct/1.9.0.nix { };
 
+    cstruct-async = callPackage ../development/ocaml-modules/cstruct/async.nix { };
+
     cstruct-lwt = callPackage ../development/ocaml-modules/cstruct/lwt.nix { };
 
     cstruct-sexp = callPackage ../development/ocaml-modules/cstruct/sexp.nix {};
