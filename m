From: "jacekpoz" <jacekpoz@cock.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quillcpp: init at 3.3.1
Date: Thu, 21 Sep 2023 07:57:41 +0000
Message-ID: <256454.patch.a5cd3b366d73@nixpkgs.nixlore.dev>
In-Reply-To: <256454@nixpkgs.nixlore.dev>
References: <256454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256454/commits/a5cd3b366d73554468a280bd5e7f709b0b0c1516
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |  7 ++++
 pkgs/by-name/qu/quillcpp/package.nix | 50 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/qu/quillcpp/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 33043a777594..ac52f4f87d8d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7608,6 +7608,13 @@
     github = "jacbart";
     githubId = 7909687;
   };
+  jacekpoz = {
+    name = "Jacek Poziemski";
+    email = "jacekpoz@cock.li";
+    matrix = "@jacekpoz:jacekpoz.pl";
+    github = "jacekpoz";
+    githubId = 64381190;
+  };
   jacfal = {
     name = "Jakub Pravda";
     email = "me@jakubpravda.net";
diff --git a/pkgs/by-name/qu/quillcpp/package.nix b/pkgs/by-name/qu/quillcpp/package.nix
new file mode 100644
index 000000000000..fc5901d26462
--- /dev/null
+++ b/pkgs/by-name/qu/quillcpp/package.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, cmake
+# docs
+, doxygen
+, sphinx
+, python311Packages
+}:
+
+stdenv.mkDerivation rec {
+  pname = "quillcpp";
+  version = "3.3.1";
+
+  src = fetchFromGitHub {
+    owner = "odygrd";
+    repo = "quill";
+    rev = "v${version}";
+    hash = "sha256-aPGAinaws60aGinUD926QgM3Mywym7tnNXJRq1xtXA0=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "fix-pkg-config-lib-and-include-paths.patch";
+      url = "https://patch-diff.githubusercontent.com/raw/odygrd/quill/pull/352.patch";
+      hash = "sha256-/p+p6OnGybV86r1jMKj+JbaW/JhwMv6Nbj6dzn4p2sQ=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    sphinx
+    python311Packages.breathe
+    python311Packages.sphinx-rtd-theme
+  ];
+
+  cmakeFlags = [
+    "-DQUILL_BUILD_TESTS=ON"
+    "-DQUILL_DOCS_GEN=ON"
+  ];
+
+  meta = with lib; {
+    description = "Asynchronous Low Latency C++ Logging Library";
+    homepage = "https://github.com/odygrd/quill";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jacekpoz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b04a5fe03243..4382d8d4c755 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1951,6 +1951,8 @@ with pkgs;
 
   quich = callPackage ../tools/misc/quich { } ;
 
+  quillcpp = callPackage ../by-name/qu/quillcpp/package.nix { };
+
   rabtap = callPackage ../tools/networking/rabtap { } ;
 
   redfang = callPackage ../tools/networking/redfang { };
