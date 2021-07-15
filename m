From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.ringo-lwt: init at 0.5
Date: Thu, 15 Jul 2021 09:27:59 +0000
Message-ID: <130256.patch.8fd75767dec0@nixpkgs.nixlore.dev>
In-Reply-To: <130256@nixpkgs.nixlore.dev>
References: <130256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130256/commits/8fd75767dec0203b4e25293e1eb0ba81d557342e
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ringo/lwt.nix | 15 +++++++++++++++
 pkgs/top-level/ocaml-packages.nix            |  1 +
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ringo/lwt.nix

diff --git a/pkgs/development/ocaml-modules/ringo/lwt.nix b/pkgs/development/ocaml-modules/ringo/lwt.nix
new file mode 100644
index 000000000000..e1113f077250
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ringo/lwt.nix
@@ -0,0 +1,15 @@
+{ lib, buildDunePackage, ringo, lwt }:
+
+buildDunePackage {
+  pname = "ringo-lwt";
+  inherit (ringo) version src doCheck useDune2;
+
+  propagatedBuildInputs = [
+    ringo
+    lwt
+  ];
+
+  meta = ringo.meta // {
+    description = "Lwt-wrappers for Ringo caches";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 4bb266cceba8..8fb8f9cbf4c8 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1176,6 +1176,7 @@ let
     resto-json = callPackage ../development/ocaml-modules/resto/json.nix { };
 
     ringo = callPackage ../development/ocaml-modules/ringo { };
+    ringo-lwt = callPackage ../development/ocaml-modules/ringo/lwt.nix { };
 
     rope = callPackage ../development/ocaml-modules/rope { };
 
