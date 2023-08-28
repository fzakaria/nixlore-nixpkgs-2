From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/69] cambrinary: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:20:08 +0000
Message-ID: <251880.patch.7cba60734255@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/7cba607342553945cb4be71e82a098466840a9a6
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cambrinary/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/cambrinary/default.nix b/pkgs/applications/misc/cambrinary/default.nix
index 67e325cbce029..e3bb8ca42d242 100644
--- a/pkgs/applications/misc/cambrinary/default.nix
+++ b/pkgs/applications/misc/cambrinary/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildPythonApplication
 , fetchFromGitHub
+, fetchpatch
+, flit-core
 , aiohttp
 , beautifulsoup4
 }:
@@ -8,7 +10,7 @@
 buildPythonApplication rec {
   pname = "cambrinary";
   version = "unstable-2023-07-16";
-  format = "flit";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "xueyuanl";
@@ -17,6 +19,19 @@ buildPythonApplication rec {
     hash = "sha256-wDcvpKAY/6lBjO5h3qKH3+Y2G2gm7spcKCXFMt/bAtE=";
   };
 
+  patches = [
+    # https://github.com/xueyuanl/cambrinary/pull/21
+    (fetchpatch {
+      name = "replace-flit-with-flit-core.patch";
+      url = "https://github.com/xueyuanl/cambrinary/commit/99a9677d0e6d817c2aae80dd6d71a9a0ad7748c7.patch";
+      hash = "sha256-w7j9y12CL0FBFkNCWGxl7A8ZiTgPMNUn+SnRTIjefog=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+
   propagatedBuildInputs = [
     aiohttp
     beautifulsoup4
