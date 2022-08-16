From: "Cserna Zsolt" <cserna.zsolt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pysnpego: fix krb5 dependency
Date: Tue, 16 Aug 2022 06:23:47 +0000
Message-ID: <186903.patch.673b2a5a4094@nixpkgs.nixlore.dev>
In-Reply-To: <186903@nixpkgs.nixlore.dev>
References: <186903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186903/commits/673b2a5a4094799dd3a5b42a3e144e3d2ba1521a
X-GitHub-Login: csernazs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyspnego imports the krb5 python package, so dependencies have been updated.

krb5 here referred to the krb5 C library which is not used directly by
pypnego.
---
 pkgs/development/python-modules/pyspnego/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyspnego/default.nix b/pkgs/development/python-modules/pyspnego/default.nix
index b6c9dfcd1a0d..4df703c4e328 100644
--- a/pkgs/development/python-modules/pyspnego/default.nix
+++ b/pkgs/development/python-modules/pyspnego/default.nix
@@ -3,7 +3,7 @@
 , cryptography
 , fetchFromGitHub
 , gssapi
-, krb5
+, pykrb5
 , ruamel-yaml
 , pytest-mock
 , pytestCheckHook
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     cryptography
     gssapi
-    krb5
+    pykrb5
     ruamel-yaml
   ];
 
