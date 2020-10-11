From: "Ruud van Asseldonk" <ruud@channable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.google_cloud_dataproc: add missing deps
Date: Sun, 11 Oct 2020 20:46:59 +0000
Message-ID: <100277.patch.e76d5f4efdf4@nixpkgs.nixlore.dev>
In-Reply-To: <100277@nixpkgs.nixlore.dev>
References: <100277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100277/commits/e76d5f4efdf4f027cf3e19a9e5995e9b2a74dce6
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google_cloud_dataproc/default.nix          | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/google_cloud_dataproc/default.nix b/pkgs/development/python-modules/google_cloud_dataproc/default.nix
index 3db04fb7d4ba..c7d0bf1b730b 100644
--- a/pkgs/development/python-modules/google_cloud_dataproc/default.nix
+++ b/pkgs/development/python-modules/google_cloud_dataproc/default.nix
@@ -4,6 +4,8 @@
 , google_api_core
 , pytest
 , mock
+, libcst
+, proto-plus
 }:
 
 buildPythonPackage rec {
@@ -16,7 +18,7 @@ buildPythonPackage rec {
   };
 
   checkInputs = [ pytest mock ];
-  propagatedBuildInputs = [ google_api_core ];
+  propagatedBuildInputs = [ google_api_core libcst proto-plus ];
 
   checkPhase = ''
     pytest tests/unit
