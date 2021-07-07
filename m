From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.uecc: init at 0.3
Date: Wed, 07 Jul 2021 07:43:39 +0000
Message-ID: <129514.patch.1735bc832445@nixpkgs.nixlore.dev>
In-Reply-To: <129514@nixpkgs.nixlore.dev>
References: <129514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129514/commits/1735bc83244585d4c89e3e248e8f40d3cf27fe94
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/uecc/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/uecc/default.nix

diff --git a/pkgs/development/ocaml-modules/uecc/default.nix b/pkgs/development/ocaml-modules/uecc/default.nix
new file mode 100644
index 000000000000..a9ba880531c4
--- /dev/null
+++ b/pkgs/development/ocaml-modules/uecc/default.nix
@@ -0,0 +1,34 @@
+{ lib, fetchFromGitLab, buildDunePackage, bigstring, alcotest, cstruct, hex }:
+
+buildDunePackage rec {
+  pname = "uecc";
+  version = "0.3";
+
+  src = fetchFromGitLab {
+    owner = "nomadic-labs";
+    repo = "ocaml-uecc";
+    rev = "v${version}";
+    sha256 = "0m3cw34254baajscrwlrj0jp5n0yad3dhgi4jh3pz89iqykj15fr";
+  };
+
+  useDune2 = true;
+
+  propagatedBuildInputs = [
+    bigstring
+  ];
+
+  checkInputs = [
+    alcotest
+    cstruct
+    hex
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Bindings for ECDH and ECDSA for 8-bit, 32-bit, and 64-bit processors";
+    homepage = https://gitlab.com/nomadic-labs/ocaml-uecc;
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.ulrikstrid ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 6e25108d04fe..2d466ab54c34 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1213,6 +1213,8 @@ let
 
     uchar = callPackage ../development/ocaml-modules/uchar { };
 
+    uecc = callPackage ../development/ocaml-modules/uecc { };
+
     utop = callPackage ../development/tools/ocaml/utop { };
 
     uuidm = callPackage ../development/ocaml-modules/uuidm { };
