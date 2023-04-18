From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ocamlPackages.0install-solver: init at 2.18
Date: Tue, 18 Apr 2023 01:19:40 +0000
Message-ID: <226748.patch.a2fb187e4cc4@nixpkgs.nixlore.dev>
In-Reply-To: <226748@nixpkgs.nixlore.dev>
References: <226748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226748/commits/a2fb187e4cc43cec877faf13fd9caaf0ddcfed0e
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/0install/solver.nix          | 18 ++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix              |  4 ++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/0install/solver.nix

diff --git a/pkgs/development/ocaml-modules/0install/solver.nix b/pkgs/development/ocaml-modules/0install/solver.nix
new file mode 100644
index 000000000000..6bd22891ddb5
--- /dev/null
+++ b/pkgs/development/ocaml-modules/0install/solver.nix
@@ -0,0 +1,18 @@
+{ lib, buildDunePackage
+, ounit2
+, ... ## 0install
+}@inputs:
+
+buildDunePackage {
+  pname = "0install-solver";
+  inherit (inputs."0install") version src;
+
+  duneVersion = "3";
+
+  doCheck = true;
+  checkInputs = [ ounit2 ];
+
+  meta = inputs."0install".meta // {
+    description = "Package dependency solver";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 9feba9783d9f..8a7e0c3796db 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -14,6 +14,10 @@ let
         inherit (self) "0install-solver";
     };
 
+    "0install-solver" = callPackage ../development/ocaml-modules/0install/solver.nix {
+        inherit (self) "0install";
+    };
+
     ### A ###
 
     afl-persistent = callPackage ../development/ocaml-modules/afl-persistent { };
