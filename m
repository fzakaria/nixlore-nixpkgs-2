From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.gluten-lwt: init 0.2.1
Date: Wed, 27 Oct 2021 11:15:50 +0000
Message-ID: <143129.patch.79d84bdd80f3@nixpkgs.nixlore.dev>
In-Reply-To: <143129@nixpkgs.nixlore.dev>
References: <143129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143129/commits/79d84bdd80f3f6ca4aa646c6788ff986367b30fd
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gluten/lwt.nix | 14 ++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/gluten/lwt.nix

diff --git a/pkgs/development/ocaml-modules/gluten/lwt.nix b/pkgs/development/ocaml-modules/gluten/lwt.nix
new file mode 100644
index 000000000000..e2643d618954
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gluten/lwt.nix
@@ -0,0 +1,14 @@
+{ buildDunePackage
+, gluten
+, lwt
+}:
+
+buildDunePackage rec {
+  pname = "gluten-lwt";
+  inherit (gluten) doCheck meta src useDune2 version;
+
+  propagatedBuildInputs = [
+    gluten
+    lwt
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 72a5d5e69061..8018e30b21cc 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -420,6 +420,7 @@ let
     getopt = callPackage ../development/ocaml-modules/getopt { };
 
     gluten = callPackage ../development/ocaml-modules/gluten { };
+    gluten-lwt = callPackage ../development/ocaml-modules/gluten/lwt.nix { };
 
     gmap = callPackage ../development/ocaml-modules/gmap { };
 
