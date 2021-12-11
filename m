From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3.pkgs.deluge-client: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:22 +0000
Message-ID: <150251.patch.c9b8d02d644f@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/c9b8d02d644f4ff7b12fe773115e8b51af91f921
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/deluge-client/default.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/deluge-client/default.nix b/pkgs/development/python-modules/deluge-client/default.nix
index 4426fe65bf5e..a1312aec4d2b 100644
--- a/pkgs/development/python-modules/deluge-client/default.nix
+++ b/pkgs/development/python-modules/deluge-client/default.nix
@@ -1,12 +1,14 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, fetchFromGitHub }:
 
 buildPythonPackage rec {
   pname = "deluge-client";
   version = "1.9.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0d2f12108a147d44590c8df63997fcb32f8b2fbc18f8cbb221f0136e2e372b85";
+  src = fetchFromGitHub {
+     owner = "JohnDoee";
+     repo = "deluge-client";
+     rev = "1.9.0";
+     sha256 = "0kjx808w6crpak0ihs32zxg6lmy3g3bv5amsfcf98h23kqz4vk5m";
   };
 
   # it will try to connect to a running instance
