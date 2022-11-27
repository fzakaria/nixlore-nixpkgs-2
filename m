From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] esptool_3: compatibility with bitstring 4
Date: Sun, 27 Nov 2022 17:59:43 +0000
Message-ID: <203309.patch.df9fc396b382@nixpkgs.nixlore.dev>
In-Reply-To: <203309@nixpkgs.nixlore.dev>
References: <203309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203309/commits/df9fc396b382060930d34c4159ee7b1bf1713cad
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/esptool/3.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/esptool/3.nix b/pkgs/tools/misc/esptool/3.nix
index 3ffa79b8c8bb..cc6744b274f2 100644
--- a/pkgs/tools/misc/esptool/3.nix
+++ b/pkgs/tools/misc/esptool/3.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, python3, openssl }:
+{ lib, fetchFromGitHub, fetchpatch, python3, openssl }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "esptool";
@@ -11,6 +11,16 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-hpPL9KNPA+S57SJoKnQewBCOybDbKep0t5RKw9a9GjM=";
   };
 
+  patches = [
+    # https://github.com/espressif/esptool/pull/802
+    (fetchpatch {
+      name = "bitstring-4-compatibility.patch";
+      url = "https://github.com/espressif/esptool/commit/16fa58415be2a7ff059ece40d4545288565d0a23.patch";
+      hash = "sha256-FYa9EvyET4P8VkdyMzJBkdxVYm0tFt2GPnfsjzBnevE=";
+      excludes = [ "setup.py" ];
+    })
+  ];
+
   postPatch = ''
     substituteInPlace test/test_imagegen.py \
       --replace "sys.executable, ESPTOOL_PY" "ESPTOOL_PY"
