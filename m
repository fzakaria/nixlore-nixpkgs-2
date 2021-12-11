From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3.pkgs.bleak: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:14 +0000
Message-ID: <150251.patch.b1f7de6f643c@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/b1f7de6f643c69816a80a45369e57b816473205a
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/bleak/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bleak/default.nix b/pkgs/development/python-modules/bleak/default.nix
index d159811efbcc..26793e5d00aa 100644
--- a/pkgs/development/python-modules/bleak/default.nix
+++ b/pkgs/development/python-modules/bleak/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, isPy3k, fetchPypi
+{ lib, buildPythonPackage, isPy3k, fetchFromGitHub
 , bluez, dbus-next, pytestCheckHook, pytest-cov
 }:
 
@@ -8,9 +8,11 @@ buildPythonPackage rec {
 
   disabled = !isPy3k;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1vnwk36qfws9amqrdaynf63dcj2gzxm0ns1l75hrczmd5j2ic1zb";
+  src = fetchFromGitHub {
+     owner = "hbldh";
+     repo = "bleak";
+     rev = "v0.13.0";
+     sha256 = "1vfrxjxpcbsldknvg65ri71h6ndk4pjcdalj4gj4qr8z3w9y4gps";
   };
 
   postPatch = ''
