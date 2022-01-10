From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.requests-toolbelt: disable warnings
Date: Mon, 10 Jan 2022 21:17:41 +0000
Message-ID: <154336.patch.6b98aa0d5469@nixpkgs.nixlore.dev>
In-Reply-To: <154336@nixpkgs.nixlore.dev>
References: <154336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154336/commits/6b98aa0d5469f20c01835bbf36f0400e19ff0c08
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../requests-toolbelt/default.nix               | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/requests-toolbelt/default.nix b/pkgs/development/python-modules/requests-toolbelt/default.nix
index 07c87bb17c0a..0417154a4a31 100644
--- a/pkgs/development/python-modules/requests-toolbelt/default.nix
+++ b/pkgs/development/python-modules/requests-toolbelt/default.nix
@@ -1,6 +1,7 @@
 { lib
 , betamax
 , buildPythonPackage
+, fetchpatch
 , fetchPypi
 , mock
 , pyopenssl
@@ -29,7 +30,17 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  patches = [
+    (fetchpatch {
+      # Fix collections.abc deprecation warning, https://github.com/requests/toolbelt/pull/246
+      name = "fix-collections-abc-deprecation.patch";
+      url = "https://github.com/requests/toolbelt/commit/7188b06330e5260be20bce8cbcf0d5ae44e34eaf.patch";
+      sha256 = "sha256-pRkG77sNglG/KsRX6JaPgk4QxmmSBXypFRp/vNA3ot4=";
+    })
+  ];
+
   disabledTests = [
+    # https://github.com/requests/toolbelt/issues/306
     "test_no_content_length_header"
     "test_read_file"
     "test_reads_file_from_url_wrapper"
@@ -41,10 +52,10 @@ buildPythonPackage rec {
     "requests_toolbelt"
   ];
 
-  meta = {
+  meta = with lib; {
     description = "Toolbelt of useful classes and functions to be used with requests";
     homepage = "http://toolbelt.rtfd.org";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ matthiasbeyer ];
+    license = licenses.asl20;
+    maintainers = with maintainers; [ matthiasbeyer ];
   };
 }
