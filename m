From: =?utf-8?q?Maxime_D=C3=A9n=C3=A8s?= <maxime.denes@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.sel init at 0.4.0
Date: Sun, 06 Aug 2023 07:53:06 +0000
Message-ID: <247479.patch.e483151452be@nixpkgs.nixlore.dev>
In-Reply-To: <247479@nixpkgs.nixlore.dev>
References: <247479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247479/commits/e483151452be59e734e960c5e7efad0e74c8a4e7
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/sel/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/sel/default.nix

diff --git a/pkgs/development/ocaml-modules/sel/default.nix b/pkgs/development/ocaml-modules/sel/default.nix
new file mode 100644
index 000000000000..83580995eb67
--- /dev/null
+++ b/pkgs/development/ocaml-modules/sel/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchurl, ppxlib, ppx_deriving, buildDunePackage }:
+
+buildDunePackage rec {
+  pname = "sel";
+  version = "0.4.0";
+
+  src = fetchurl {
+    url = "https://github.com/gares/sel/releases/download/v${version}/sel-${version}.tbz";
+    hash = "sha256-Sp0eSeKyFmMvOQrebqLKP+HbHQB0D0eAmEjDzxnFL1I=";
+  };
+
+  buildInputs = [
+    ppxlib
+  ];
+
+  propagatedBuildInputs = [
+    ppx_deriving
+  ];
+
+  meta = {
+    description = "A simple event library";
+    homepage = "https://github.com/gares/sel/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0e7e26bfc82a..457f306698e9 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1541,6 +1541,8 @@ let
 
     sedlex = callPackage ../development/ocaml-modules/sedlex { };
 
+    sel = callPackage ../development/ocaml-modules/sel {};
+
     semaphore-compat = callPackage ../development/ocaml-modules/semaphore-compat { };
 
     semver = callPackage ../development/ocaml-modules/semver { };
