From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexget: 3.5.36 -> 3.6.0
Date: Mon, 10 Apr 2023 20:26:18 +0000
Message-ID: <225638.patch.6e61bca3a545@nixpkgs.nixlore.dev>
In-Reply-To: <225638@nixpkgs.nixlore.dev>
References: <225638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225638/commits/6e61bca3a545b03f35e4143141cb3d96a2f00f88
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Flexget/Flexget/releases/tag/v3.6.0
---
 .../applications/networking/flexget/default.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
index 93376ecc44e6..1509fbe9da43 100644
--- a/pkgs/applications/networking/flexget/default.nix
+++ b/pkgs/applications/networking/flexget/default.nix
@@ -14,24 +14,12 @@ let
           hash = "sha256-lfwC9/wfMZmqpHqKdXQ3E0z2GOnZlMhO/9U/Uww4WG8=";
         };
       });
-
-      # Flexget's transmission plugin is not currently compatible with the 4.x
-      # branch for transmission-rpc.
-      transmission-rpc = super.transmission-rpc.overridePythonAttrs (old: rec {
-        version = "3.4.2";
-        src = fetchFromGitHub {
-          owner = "Trim21";
-          repo = "transmission-rpc";
-          rev = "refs/tags/v${version}";
-          hash = "sha256-7XbL6plIPZHQ/0Z+7bvtj8hqkh4klFyIV73DnrUAkps=";
-        };
-      });
     };
   };
 in
 python.pkgs.buildPythonApplication rec {
   pname = "flexget";
-  version = "3.5.36";
+  version = "3.6.0";
   format = "pyproject";
 
   # Fetch from GitHub in order to use `requirements.in`
@@ -39,7 +27,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "Flexget";
     repo = "Flexget";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Aj3dOdZTpqBocBFySPZjvjeOZs7eAJeKqm7ykh0Y1CE=";
+    hash = "sha256-VsXiWsvEjRhWckwqHcUPx2B9mwOUmRLLHIM5ALoW9GI=";
   };
 
   postPatch = ''
@@ -99,6 +87,7 @@ python.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [
     "flexget"
+    "flexget.plugins.clients.transmission"
   ];
 
   meta = with lib; {
