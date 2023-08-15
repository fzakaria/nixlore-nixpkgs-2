From: "Alexis Praga" <alexis.praga@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] spectra: init at 0.0.11.
Date: Tue, 15 Aug 2023 12:32:32 +0000
Message-ID: <249329.patch.0838b6fcce55@nixpkgs.nixlore.dev>
In-Reply-To: <249329@nixpkgs.nixlore.dev>
References: <249329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249329/commits/0838b6fcce557e9dc7dbd066ad961fdf34687d60
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency for multiqc.
---
 .../python-modules/spectra/default.nix        | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/spectra/default.nix

diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
new file mode 100644
index 000000000000..c6788acfce9c
--- /dev/null
+++ b/pkgs/development/python-modules/spectra/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, colormath, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  version = "0.0.11";
+  pname = "spectra";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-jrNipRh8tjzuE80BGGeZwMeRo6077FeyeRMuElIXYrg=";
+  };
+  doCheck = false;
+  propagatedBuildInputs = [ colormath ];
+
+  meta = with lib; {
+    description = "Python library that makes color math, color scales, and color-space conversion easy";
+    homepage = "https://github.com/jsvine/spectra";
+    license = licenses.mit;
+    maintainers = with maintainers; [ apraga ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7197a85ef138..37cc2101cf1e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13933,6 +13933,8 @@ self: super: with self; {
 
   speaklater3 = callPackage ../development/python-modules/speaklater3 { };
 
+  spectra = callPackage ../development/python-modules/spectra { };
+
   spectral-cube = callPackage ../development/python-modules/spectral-cube { };
 
   speechbrain = callPackage ../development/python-modules/speechbrain { };
