From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imagehash: init at 4.3.1
Date: Sat, 07 Jan 2023 23:22:53 +0000
Message-ID: <209591.patch.b920f2b53b08@nixpkgs.nixlore.dev>
In-Reply-To: <209591@nixpkgs.nixlore.dev>
References: <209591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209591/commits/b920f2b53b08f5186b9845244bf5d1fff41d95d5
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imagehash/default.nix      | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/imagehash/default.nix

diff --git a/pkgs/development/python-modules/imagehash/default.nix b/pkgs/development/python-modules/imagehash/default.nix
new file mode 100644
index 000000000000..adc13af421e7
--- /dev/null
+++ b/pkgs/development/python-modules/imagehash/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, numpy
+, six
+, scipy
+, pillow
+, pywavelets
+}:
+
+buildPythonPackage rec {
+  pname = "imagehash";
+  version = "4.3.1";
+
+  src = fetchFromGitHub {
+    owner = "JohannesBuchner";
+    repo = "imagehash";
+    rev = "v${version}";
+    hash = "sha256-Tsq10TZqnzNTuO4goKjdylN4Eqy7DNbHLjr5n3+nidM=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    six
+    scipy
+    pillow
+    pywavelets
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "A Python Perceptual Image Hashing Module";
+    homepage = "https://github.com/JohannesBuchner/imagehash";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ e1mo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdb5b38c7b6c..ea51d6ce620f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4491,6 +4491,8 @@ self: super: with self; {
 
   imagecorruptions = callPackage ../development/python-modules/imagecorruptions { };
 
+  imagehash = callPackage ../development/python-modules/imagehash { };
+
   imageio = callPackage ../development/python-modules/imageio { };
 
   imageio-ffmpeg = callPackage ../development/python-modules/imageio-ffmpeg { };
