From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/69] python310Packages.pytest-cid: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:20:46 +0000
Message-ID: <251880.patch.4d1c786f7a76@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/4d1c786f7a7683de4f5346e94f35a5e3e3930ec4
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-cid/default.nix       | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-cid/default.nix b/pkgs/development/python-modules/pytest-cid/default.nix
index c46d4409a4e3d..0187eae8dbbc6 100644
--- a/pkgs/development/python-modules/pytest-cid/default.nix
+++ b/pkgs/development/python-modules/pytest-cid/default.nix
@@ -1,6 +1,8 @@
 { lib
 , fetchFromGitHub
+, fetchpatch
 , buildPythonPackage
+, flit-core
 , pythonOlder
 , py-cid
 , pytestCheckHook
@@ -10,7 +12,7 @@
 buildPythonPackage rec {
   pname = "pytest-cid";
   version = "1.1.1";
-  format = "flit";
+  format = "pyproject";
   disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
@@ -20,11 +22,24 @@ buildPythonPackage rec {
     hash = "sha256-H2RtMGYWukowTTfqZSx+hikxzkqw1v5bA4AfZfiVl8U=";
   };
 
+  patches = [
+    # https://github.com/ntninja/pytest-cid/pull/2
+    (fetchpatch {
+      name = "replace-flit-with-flit-core.patch";
+      url = "https://github.com/ntninja/pytest-cid/commit/f4a24a28d7893d3a0232d7745f14282609120b14.patch";
+      hash = "sha256-1T+VsUXJ68YHTpxZYPcI2jfiRGoc/JBZwVEOm8ajvmE=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace "pytest >= 5.0, < 7.0" "pytest >= 5.0"
   '';
 
+  nativeBuildInputs = [
+    flit-core
+  ];
+
   propagatedBuildInputs = [
     py-cid
   ];
