From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "Revert "python3Packages.bokeh: 2.2.3 -> 2.3.0""
Date: Wed, 07 Apr 2021 15:41:58 +0000
Message-ID: <118737.patch.c6ed6450c935@nixpkgs.nixlore.dev>
In-Reply-To: <118737@nixpkgs.nixlore.dev>
References: <118737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118737/commits/c6ed6450c9357c95d542b60e866b82f2475afb16
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bokeh is now used with a supposedly compatible version of panel.
This reverts commit 3660d282acaf1e00aecdb38fa9a4d848f599b8ba.
---
 pkgs/development/python-modules/bokeh/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
index 9375aa22a3fe..cbe00ec32f95 100644
--- a/pkgs/development/python-modules/bokeh/default.nix
+++ b/pkgs/development/python-modules/bokeh/default.nix
@@ -33,11 +33,12 @@
 
 buildPythonPackage rec {
   pname = "bokeh";
-  version = "2.2.3";  # update together with panel which is not straightforward
+  # update together with panel which is not straightforward
+  version = "2.3.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "c4a3f97afe5f525019dd58ee8c4e3d43f53fe1b1ac264ccaae9b02c07b2abc17";
+    sha256 = "dd417708f90702190222b1068a645acae99e66d4b58d7a336d545aeaa04e9b40";
   };
 
   patches = [
