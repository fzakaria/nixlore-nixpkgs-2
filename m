From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.flex: init unstable-2020-09-12
Date: Tue, 19 Apr 2022 20:03:03 +0000
Message-ID: <169357.patch.c985701e9e27@nixpkgs.nixlore.dev>
In-Reply-To: <169357@nixpkgs.nixlore.dev>
References: <169357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169357/commits/c985701e9e27d4c389f2fa3a84ea03354a2c49f8
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/flex/default.nix            | 22 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/flex/default.nix

diff --git a/pkgs/development/ocaml-modules/flex/default.nix b/pkgs/development/ocaml-modules/flex/default.nix
new file mode 100644
index 000000000000..c9db2440e01c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/flex/default.nix
@@ -0,0 +1,22 @@
+{ buildDunePackage, fetchFromGitHub, lib, reason }:
+
+buildDunePackage rec {
+  pname = "flex";
+  version = "unstable-2020-09-12";
+
+  src = fetchFromGitHub {
+    owner = "jordwalke";
+    repo = "flex";
+    rev = "6ff12fe4f96749ffd3c0ea3d9962742767937b4a";
+    sha256 = "sha256-GomTOdlU5ZwElKK8CM4DEMr51YDIrFKmTxUCGMLL3c4=";
+  };
+
+  nativeBuildInputs = [ reason ];
+
+  meta = with lib; {
+    description = "Native Reason implementation of CSS Flexbox layout. An Yoga project port";
+    homepage = "https://github.com/jordwalke/flex";
+    maintainers = with maintainers; [ superherointj ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 68ffcdcec776..4d335625ce2d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -425,6 +425,8 @@ let
       inherit (pkgs) flac;
     };
 
+    flex = callPackage ../development/ocaml-modules/flex { };
+
     fmt = callPackage ../development/ocaml-modules/fmt { };
 
     fontconfig = callPackage ../development/ocaml-modules/fontconfig {
