From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3.pkgs.click-plugins: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:40 +0000
Message-ID: <150251.patch.5b21ef8ca5f2@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/5b21ef8ca5f2d13db106f2c87eb9246009fb36aa
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/click-plugins/default.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/click-plugins/default.nix b/pkgs/development/python-modules/click-plugins/default.nix
index 31ae00a348df..ab2cbba5aae9 100644
--- a/pkgs/development/python-modules/click-plugins/default.nix
+++ b/pkgs/development/python-modules/click-plugins/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi,
+{ lib, buildPythonPackage, fetchFromGitHub,
   click, pytest
 }:
 
@@ -6,9 +6,11 @@ buildPythonPackage rec {
   pname = "click-plugins";
   version = "1.1.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "46ab999744a9d831159c3411bb0c79346d94a444df9a3a3742e9ed63645f264b";
+  src = fetchFromGitHub {
+     owner = "click-contrib";
+     repo = "click-plugins";
+     rev = "1.1.1";
+     sha256 = "04bx148n8v656zrx350g4bxw14fsapncdl3kzy6qwydk8x4zir4i";
   };
 
   propagatedBuildInputs = [
