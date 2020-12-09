From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.transformers: 4.0.0 -> 4.0.1
Date: Wed, 09 Dec 2020 19:01:38 +0000
Message-ID: <106474.patch.0b6fe8688cf7@nixpkgs.nixlore.dev>
In-Reply-To: <106474@nixpkgs.nixlore.dev>
References: <106474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106474/commits/0b6fe8688cf7eeb22ef735f6115bbfe5b5581030
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release has some fixes:

https://github.com/huggingface/transformers/releases/tag/v4.0.1
---
 pkgs/development/python-modules/transformers/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index 39fd7a11d0df..49fbd953d536 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -1,7 +1,7 @@
 { buildPythonPackage
 , stdenv
 , fetchFromGitHub
-, boto3
+, isPy39
 , cookiecutter
 , filelock
 , regex
@@ -18,13 +18,14 @@
 
 buildPythonPackage rec {
   pname = "transformers";
-  version = "4.0.0";
+  version = "4.0.1";
+  disabled = isPy39;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = pname;
     rev = "v${version}";
-    sha256 = "17djq32pq8d6vqip7i9pda0ldigmzckbbcd278llmpxdriqd4llg";
+    sha256 = "1h53a3n6fdrx3ns1h1ip273hzd9pkm9m1qh41si75csb8mi1dq3d";
   };
 
   propagatedBuildInputs = [
