From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.pysam: disable faulty test
Date: Fri, 24 Mar 2023 15:18:30 +0000
Message-ID: <222906.patch.09b8e7b19320@nixpkgs.nixlore.dev>
In-Reply-To: <222906@nixpkgs.nixlore.dev>
References: <222906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222906/commits/09b8e7b19320aef0b62312dc5f8668d4ef660ba6
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysam/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
index 86a81d14d747..acc75c7fa3c6 100644
--- a/pkgs/development/python-modules/pysam/default.nix
+++ b/pkgs/development/python-modules/pysam/default.nix
@@ -9,6 +9,7 @@
 , libdeflate
 , xz
 , pytest
+, pythonAtLeast
 , samtools
 , zlib
 }:
@@ -75,6 +76,7 @@ buildPythonPackage rec {
 
     # Deselect tests that are known to fail due to upstream issues
     # See https://github.com/pysam-developers/pysam/issues/961
+    # See https://github.com/pysam-developers/pysam/issues/1151
     py.test \
       --deselect tests/AlignmentFileHeader_test.py::TestHeaderBAM::test_dictionary_access_works \
       --deselect tests/AlignmentFileHeader_test.py::TestHeaderBAM::test_header_content_is_as_expected \
@@ -93,6 +95,7 @@ buildPythonPackage rec {
       --deselect tests/AlignmentFile_test.py::TestIteratorRowAllBAM::testIterate \
       --deselect tests/StreamFiledescriptors_test.py::StreamTest::test_text_processing \
       --deselect tests/compile_test.py::BAMTest::testCount \
+      ${lib.optionalString (pythonAtLeast "3.11") "--deselect tests/AlignmentFilePileup_test.py::TestPileupObjects::testIteratorOutOfScope"} \
       tests/
   '';
 
