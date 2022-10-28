From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.fastapi-mail: 1.2.2 -> 1.2.4
Date: Fri, 28 Oct 2022 13:58:38 +0000
Message-ID: <198285.patch.a9b64306a17d@nixpkgs.nixlore.dev>
In-Reply-To: <198285@nixpkgs.nixlore.dev>
References: <198285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198285/commits/a9b64306a17db1e79b0837df36b3400a84f012d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sabuhish/fastapi-mail/releases/tag/1.2.4
---
 .../python-modules/fastapi-mail/default.nix            | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-mail/default.nix b/pkgs/development/python-modules/fastapi-mail/default.nix
index c301bda76e91..73b618522405 100644
--- a/pkgs/development/python-modules/fastapi-mail/default.nix
+++ b/pkgs/development/python-modules/fastapi-mail/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "fastapi-mail";
-  version = "1.2.2";
+  version = "1.2.4";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -28,12 +28,16 @@ buildPythonPackage rec {
     owner = "sabuhish";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-+i/p4KVppsOkj2TEoZKmjrlnkhk2wxPg2enh2QCXiQI=";
+    hash = "sha256-6Iwgl15adc6wK7i8sFLeSf2HSvMo/Sx/BI44qboNnRM=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace 'starlette = "^0.21.0"' 'starlette = "*"'
+      --replace 'version = "1.2.2"' 'version = "${version}"' \
+      --replace 'aiosmtplib = "^2.0"' 'aiosmtplib = "*"' \
+      --replace 'pydantic = "^1.8"' 'pydantic = "*"' \
+      --replace 'starlette = "^0.22.0"' 'starlette = "*"' \
+      --replace 'black = "^22.12.0"' ""
   '';
 
   nativeBuildInputs = [
