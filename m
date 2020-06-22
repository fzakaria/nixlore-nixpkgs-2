From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python2Packages.inflect: disable python2, abandoned
Date: Mon, 22 Jun 2020 22:51:20 +0000
Message-ID: <91322.patch.fae81c5c0268@nixpkgs.nixlore.dev>
In-Reply-To: <91322@nixpkgs.nixlore.dev>
References: <91322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91322/commits/fae81c5c0268fa61e4a7ec695adbdd3e8fa5b3dc
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inflect/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/inflect/default.nix b/pkgs/development/python-modules/inflect/default.nix
index d4e544ad8d43..b7fbe41f691f 100644
--- a/pkgs/development/python-modules/inflect/default.nix
+++ b/pkgs/development/python-modules/inflect/default.nix
@@ -1,8 +1,9 @@
-{ buildPythonPackage, fetchPypi, setuptools_scm, nose, six, importlib-metadata, toml }:
+{ buildPythonPackage, fetchPypi, isPy27, setuptools_scm, nose, six, importlib-metadata, toml }:
 
 buildPythonPackage rec {
   pname = "inflect";
   version = "4.1.0";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
