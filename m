From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ocamPackages.0install: init at 2.18
Date: Tue, 18 Apr 2023 01:19:39 +0000
Message-ID: <226748.patch.052852d9b6bf@nixpkgs.nixlore.dev>
In-Reply-To: <226748@nixpkgs.nixlore.dev>
References: <226748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226748/commits/052852d9b6bf12a9f8e15aa8c343054f500d9050
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/0install/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  6 +++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/0install/default.nix

diff --git a/pkgs/development/ocaml-modules/0install/default.nix b/pkgs/development/ocaml-modules/0install/default.nix
new file mode 100644
index 000000000000..82a4992b65ef
--- /dev/null
+++ b/pkgs/development/ocaml-modules/0install/default.nix
@@ -0,0 +1,42 @@
+{ lib, fetchFromGitHub, buildDunePackage
+, yojson, xmlm, lwt, lwt_react, ocurl, sha
+, ounit2, gnupg, unzip
+, ... ## 0install-solver
+}@inputs:
+
+buildDunePackage rec {
+  pname = "0install";
+  version = "2.18";
+
+  duneVersion = "3";
+
+  src = fetchFromGitHub {
+    owner = "0install";
+    repo = "0install";
+    rev = "v${version}";
+    sha256 = "sha256-CxADWMYZBPobs65jeyMQjqu3zmm2PgtNgI/jUsYUp8I=";
+  };
+
+  propagatedBuildInputs = [
+    inputs."0install-solver"
+    yojson
+    xmlm
+    lwt
+    lwt_react
+    ocurl
+    sha
+  ];
+
+  ## REVIEW: Can't get tests to work; it seems some tests try to access `/build`
+  ## and then fail with a Unix error EPERM.
+  doCheck = false;
+  checkInputs = [ ounit2 ];
+  nativeCheckInputs = [ gnupg unzip ];
+
+  meta = {
+    description = "Decentralised installation system";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ lib.maintainers.niols ];
+    homepage = "https://github.com/0install/0install";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0f3e5905b5e9..9feba9783d9f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -8,6 +8,12 @@ let
   {
     inherit ocaml;
 
+    ### 0 ###
+
+    "0install" = callPackage ../development/ocaml-modules/0install {
+        inherit (self) "0install-solver";
+    };
+
     ### A ###
 
     afl-persistent = callPackage ../development/ocaml-modules/afl-persistent { };
