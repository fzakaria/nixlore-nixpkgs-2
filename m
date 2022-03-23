From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchpypi: remove useless parentheses
Date: Wed, 23 Mar 2022 05:40:39 +0000
Message-ID: <165378.patch.b4b23208dce4@nixpkgs.nixlore.dev>
In-Reply-To: <165378@nixpkgs.nixlore.dev>
References: <165378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165378/commits/b4b23208dce4b7bf925514b1cc2479b777fe37f9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/fetchpypi.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/fetchpypi.nix b/pkgs/development/interpreters/python/fetchpypi.nix
index ebd277cd2bdf..3107780fb90a 100644
--- a/pkgs/development/interpreters/python/fetchpypi.nix
+++ b/pkgs/development/interpreters/python/fetchpypi.nix
@@ -14,9 +14,9 @@ let
     # Fetch a source tarball.
       "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${pname}-${version}.${extension}";
 
-    compute = (if format == "wheel" then computeWheelUrl
+    compute = if format == "wheel" then computeWheelUrl
       else if format == "setuptools" then computeSourceUrl
-      else throw "Unsupported format ${format}");
+      else throw "Unsupported format ${format}";
 
   in compute (builtins.removeAttrs attrs ["format"]);
 
