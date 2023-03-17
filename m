From: "Jean-Paul Calderone" <exarkun@twistedmatrix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3Packages.greenlet: Hide the derivation
Date: Fri, 17 Mar 2023 16:59:54 +0000
Message-ID: <221693.patch.2a871d98e348@nixpkgs.nixlore.dev>
In-Reply-To: <221693@nixpkgs.nixlore.dev>
References: <221693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221693/commits/2a871d98e348d57031badedacd27ce9834f49ab2
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows other packages to include an unconditional `greenlet` build input
while still working on PyPy, where the third-party greenlet package isn't
supported but there is a built-in equivalent.
---
 pkgs/development/python-modules/greenlet/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/greenlet/default.nix b/pkgs/development/python-modules/greenlet/default.nix
index e8a4e862b78e..08c77cb8ee6c 100644
--- a/pkgs/development/python-modules/greenlet/default.nix
+++ b/pkgs/development/python-modules/greenlet/default.nix
@@ -6,13 +6,12 @@
 , psutil
 , pytestCheckHook
 }:
-
-
-buildPythonPackage rec {
+if isPyPy
+then null # builtin for pypy
+else buildPythonPackage rec {
   pname = "greenlet";
   version = "2.0.2";
   format = "setuptools";
-  disabled = isPyPy; # builtin for pypy
 
   src = fetchPypi {
     inherit pname version;
