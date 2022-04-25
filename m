From: "lxb" <liuxiaobo666233@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Fixed imbox default.nix
Date: Mon, 25 Apr 2022 07:07:14 +0000
Message-ID: <170213.patch.a13428d4fa46@nixpkgs.nixlore.dev>
In-Reply-To: <170213@nixpkgs.nixlore.dev>
References: <170213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170213/commits/a13428d4fa46fa6e569c17ca845e78243992326e
X-GitHub-Login: liuhh666233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imbox/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/imbox/default.nix b/pkgs/development/python-modules/imbox/default.nix
index 11b747022ccc..f49599e2769b 100644
--- a/pkgs/development/python-modules/imbox/default.nix
+++ b/pkgs/development/python-modules/imbox/default.nix
@@ -2,7 +2,7 @@
 
 buildPythonPackage rec {
   pname = "imbox";
-  version = "0.1.0";
+  version = "0.9.6";
 
   # pypi source doesn't contain tests
   src = fetchFromGitHub {
@@ -17,9 +17,7 @@ buildPythonPackage rec {
     ./patches/Support-to-parse-chinese-attachment-file-name.patch
   ];
 
-  propagatedBuildInputs = [ setuptools chardet ];
-
-  pytestFlagsArray = [ "-n" "$NIX_BUILD_CORES" ];
+  propagatedBuildInputs = [ chardet ];
 
   doCheck = false;
 
