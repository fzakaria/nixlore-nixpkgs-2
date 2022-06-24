From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] init python3Packages.svgelements @ 1.6.12-ish
Date: Fri, 24 Jun 2022 23:39:26 +0000
Message-ID: <178901.patch.db94e0751dc8@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901/commits/db94e0751dc8db7154d4febc5ee18aa990a1635e
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/svgelements/default.nix    | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/svgelements/default.nix

diff --git a/pkgs/development/python-modules/svgelements/default.nix b/pkgs/development/python-modules/svgelements/default.nix
new file mode 100644
index 000000000000..e1b4abeb82ea
--- /dev/null
+++ b/pkgs/development/python-modules/svgelements/default.nix
@@ -0,0 +1,35 @@
+# https://github.com/meerk40t/svgelements
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytest
+, numpy
+, scipy
+}:
+
+buildPythonPackage rec {
+  version = "1.6.12"; # not quite!
+  src = fetchFromGitHub {
+    owner = "meerk40t";
+    repo = "svgelements";
+    rev = "761bb315a6c12a8fcea990276570780a07fc492f";
+    sha256 = "sha256-DQU+88Twt6J2TLa745kgS9UKNcYxLpH+ti8uxymS4Rw=";
+  };
+
+  pname = "svgelements";
+
+  propagatedBuildInputs = [ numpy scipy ];
+
+  checkInputs = [ pytest ];
+  checkPhase = ''
+    pytest test
+  '';
+
+  meta = with lib; {
+    description = "svgelements does high fidelity SVG parsing and geometric rendering.";
+    homepage = "https://github.com/meerk40t/svgelements";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [rrix];
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d9fbaa2df4b1..68277dd6be7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10250,6 +10250,8 @@ in {
 
   svgwrite = callPackage ../development/python-modules/svgwrite { };
 
+  svgelements = callPackage ../development/python-modules/svgelements { };
+
   swagger-spec-validator = callPackage ../development/python-modules/swagger-spec-validator { };
 
   swagger-ui-bundle = callPackage ../development/python-modules/swagger-ui-bundle { };
