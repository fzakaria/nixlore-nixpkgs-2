From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/69] pynitrokey: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:21:07 +0000
Message-ID: <251880.patch.d9a1375b789a@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/d9a1375b789aa40e03098fe41b200011a6ee1565
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pynitrokey/default.nix | 25 +++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/pynitrokey/default.nix b/pkgs/tools/security/pynitrokey/default.nix
index 337d08da96242..633e78459b390 100644
--- a/pkgs/tools/security/pynitrokey/default.nix
+++ b/pkgs/tools/security/pynitrokey/default.nix
@@ -11,13 +11,32 @@ with python3Packages;
 buildPythonApplication rec {
   pname = "pynitrokey";
   version = "0.4.39";
-  format = "flit";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-KXYHeWwV9Tw1ZpO/vASHjDnceeb+1K0yIUohb7EcRAI=";
   };
 
+  # We need to replace the dynamic version with a hardcoded one. The upstream
+  # project reads from a file to set the __version__ attribute, but flit-core
+  # cannot get that value unless it imports the module. In order to import the
+  # module, it thinks it needs all of the runtime dependencies at build-time.
+  # This is wasteful, but it also does not work well with our method of relaxing
+  # overly tight dependency constraints.
+  #
+  postPatch = ''
+    sed -i '/name = "pynitrokey"/a version = "${version}"' pyproject.toml
+
+    substituteInPlace pyproject.toml \
+      --replace 'dynamic = ["version", "description"]' 'dynamic = ["description"]'
+  '';
+
+  nativeBuildInputs = [
+    flit-core
+    pythonRelaxDepsHook
+  ];
+
   propagatedBuildInputs = [
     certifi
     cffi
@@ -41,10 +60,6 @@ buildPythonApplication rec {
     typing-extensions
   ];
 
-  nativeBuildInputs = [
-    pythonRelaxDepsHook
-  ];
-
   pythonRelaxDeps = [
     "click"
     "cryptography"
