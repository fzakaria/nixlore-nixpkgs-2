From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.typecode: remove postPatch section
Date: Thu, 25 May 2023 07:47:29 +0000
Message-ID: <233943.patch.5238e8290046@nixpkgs.nixlore.dev>
In-Reply-To: <233943@nixpkgs.nixlore.dev>
References: <233943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233943/commits/5238e829004687c988ab6638c2c1a28b494d397d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typecode/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/typecode/default.nix b/pkgs/development/python-modules/typecode/default.nix
index 4b31e05a495f..9bcb05076c4e 100644
--- a/pkgs/development/python-modules/typecode/default.nix
+++ b/pkgs/development/python-modules/typecode/default.nix
@@ -25,12 +25,6 @@ buildPythonPackage rec {
     hash = "sha256-Glc5QiTVr//euymeNTxGN+FVaOEa6cUxHGyGo9bQrJc=";
   };
 
-  postPatch = ''
-    # PEP440 support was removed in newer setuptools, https://github.com/nexB/typecode/pull/31
-    substituteInPlace setup.cfg \
-      --replace ">=3.6.*" ">=3.6"
-  '';
-
   dontConfigure = true;
 
   nativeBuildInputs = [
@@ -67,6 +61,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/nexB/typecode";
     changelog = "https://github.com/nexB/typecode/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = [ ];
+    maintainers = with maintainers; [ ];
   };
 }
