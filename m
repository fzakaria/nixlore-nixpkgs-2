From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] checkov: 2.1.20 -> 2.2.258
Date: Fri, 13 Jan 2023 11:08:46 +0000
Message-ID: <210516.patch.2dfa0d410ba1@nixpkgs.nixlore.dev>
In-Reply-To: <210516@nixpkgs.nixlore.dev>
References: <210516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210516/commits/2dfa0d410ba198a929b5db94fd8b94f93efe5c17
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/checkov/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index 7a0b4707b7e7..fb34df394071 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -15,16 +15,6 @@ let
         doCheck = false;
       });
 
-      jsonschema = super.jsonschema.overridePythonAttrs (oldAttrs: rec {
-        version = "3.2.0";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "sha256-yKhbKNN3zHc35G4tnytPRO48Dh3qxr9G3e/HGH0weXo=";
-        };
-        SETUPTOOLS_SCM_PRETEND_VERSION = version;
-        doCheck = false;
-      });
-
     };
   };
 in
@@ -57,6 +47,7 @@ buildPythonApplication rec {
     aiomultiprocess
     argcomplete
     bc-detect-secrets
+    bc-jsonpath-ng
     bc-python-hcl2
     boto3
     cachetools
@@ -81,6 +72,7 @@ buildPythonApplication rec {
     policyuniverse
     prettytable
     pycep-parser
+    pyston-autoload
     pyyaml
     semantic-version
     tabulate
