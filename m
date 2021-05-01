From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] fetchPythonRequirements: fixes - add `linux` platform wheels - cleanup/refactor nativeBuildInputs - fix curl args
Date: Sat, 01 May 2021 19:25:12 +0000
Message-ID: <121425.patch.5893d09cccbd@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425/commits/5893d09cccbddc8c44848750554595c64e73082a
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/fetch-python-requirements.nix       | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
index 154bdd74596c..460544cac359 100644
--- a/pkgs/development/interpreters/python/fetch-python-requirements.nix
+++ b/pkgs/development/interpreters/python/fetch-python-requirements.nix
@@ -63,6 +63,7 @@ let
           "manylinux1_x86_64"
           "manylinux2010_x86_64"
           "manylinux2014_x86_64"
+          "linux_x86_64"
         ];
         "x86_64-darwin" =
           lib.forEach (lib.range 0 15) (minor: "macosx_10_${builtins.toString minor}_x86_64");
@@ -70,6 +71,7 @@ let
           "manylinux1_aarch64"
           "manylinux2010_aarch64"
           "manylinux2014_aarch64"
+          "linux_aarch64"
         ];
       };
       platforms = if sysToPlatforms ? "${targetSystem}" then sysToPlatforms."${targetSystem}" else throw ''
@@ -105,7 +107,7 @@ let
         outputHashAlgo = "sha256";
         inherit outputHash;
 
-        nativeBuildInputs = with python3.pkgs; [ pythonWithMitmproxy pythonPip curl cacert ];
+        nativeBuildInputs = [ pythonWithMitmproxy pythonPip curl cacert ];
 
         dontUnpack = true;
         dontInstall = true;
@@ -141,7 +143,7 @@ let
 
           # wait for proxy to come up
           while sleep 0.5; do
-            timeout 5 curl -fLsS --proxy http://localhost:$proxyPort http://pypi.org && break
+            timeout 5 curl -fs --proxy http://localhost:$proxyPort http://pypi.org && break
           done
 
           mkdir $out
