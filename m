From: "Adrian Filip" <realadrianfilip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add giter8 package
Date: Mon, 20 Feb 2023 21:00:12 +0000
Message-ID: <217360.patch.02441c5c3358@nixpkgs.nixlore.dev>
In-Reply-To: <217360@nixpkgs.nixlore.dev>
References: <217360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217360/commits/02441c5c3358b555218df075df138aefa0d3b6a8
X-GitHub-Login: adrianfilip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/giter8/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/tools/giter8/default.nix

diff --git a/pkgs/development/tools/giter8/default.nix b/pkgs/development/tools/giter8/default.nix
new file mode 100644
index 000000000000..9ad9b6cd28d5
--- /dev/null
+++ b/pkgs/development/tools/giter8/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, curl, cacert }:
+
+let 
+  version="0.16.1";
+in stdenv.mkDerivation {
+  name = "giter8";
+  src = fetchurl {
+    url = "https://github.com/foundweekends/giter8/archive/refs/tags/v${version}.tar.gz";
+    sha256 = "sha256-5rXSKD4W0B3dOlY42Qj8U4S/jSWvGq66slXcH8sqb9c=";
+  };
+  buildInputs = [ curl cacert];
+  buildPhase = ''
+  '';
+  installPhase = ''
+    mkdir -p $out/bin
+    curl https://repo1.maven.org/maven2/org/foundweekends/giter8/giter8-bootstrap_2.12/${version}/giter8-bootstrap_2.12-${version}.sh > $out/bin/g8
+    chmod +x $out/bin/g8
+  '';
+  propagatedBuildInputs = [ ];
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7efde9759d39..6e1e083ded7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4758,6 +4758,8 @@ with pkgs;
 
   gdrive = callPackage ../applications/networking/gdrive { };
 
+  giter8 = callPackage ../development/tools/giter8 {};
+
   gdu = callPackage ../tools/system/gdu { };
 
   gfxreconstruct = callPackage ../tools/graphics/gfxreconstruct { };
