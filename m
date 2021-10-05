From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python3Packages.extractcode: skip test test_extract_rar_with_trailing_data
Date: Tue, 05 Oct 2021 15:22:45 +0000
Message-ID: <140627.patch.ff0921bc0f82@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627/commits/ff0921bc0f8254c065dcc58d953db1fe047cc7b0
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/extractcode/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/extractcode/default.nix b/pkgs/development/python-modules/extractcode/default.nix
index 93374bd004c9..60b96d8f24f0 100644
--- a/pkgs/development/python-modules/extractcode/default.nix
+++ b/pkgs/development/python-modules/extractcode/default.nix
@@ -45,6 +45,7 @@ buildPythonPackage rec {
   # test_uncompress_* wants to use a binary to extract instead of the provided library
   disabledTests = [
     "test_uncompress_lz4_basic"
+    "test_extract_rar_with_trailing_data"
     "test_extract_tarlz4_basic"
     "test_extract_rar_with_trailing_data"
     # tries to parse /boot/vmlinuz-*, which is not available in the nix sandbox
