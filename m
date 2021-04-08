From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ipympl: fix build
Date: Thu, 08 Apr 2021 15:01:46 +0000
Message-ID: <118820.patch.94cfb8770f23@nixpkgs.nixlore.dev>
In-Reply-To: <118820@nixpkgs.nixlore.dev>
References: <118820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118820/commits/94cfb8770f231c9f2373f09f7d855b2bb42e7387
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipympl/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ipympl/default.nix b/pkgs/development/python-modules/ipympl/default.nix
index 44c8c7bfd061..7d563962fd3d 100644
--- a/pkgs/development/python-modules/ipympl/default.nix
+++ b/pkgs/development/python-modules/ipympl/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, ipywidgets, matplotlib }:
+{ lib, buildPythonPackage, fetchPypi, ipywidgets, jupyter-packaging, matplotlib }:
 
 buildPythonPackage rec {
   pname = "ipympl";
@@ -9,6 +9,8 @@ buildPythonPackage rec {
     sha256 = "f0f1f356d8cb9d4fb51bb86dbbf837c190145316cb72f66081872ebc4d6db0a1";
   };
 
+  buildInputs = [ jupyter-packaging ];
+
   propagatedBuildInputs = [ ipywidgets matplotlib ];
 
   # There are no unit tests in repository
