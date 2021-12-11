From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3.pkgs.clickhouse-cityhash: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:44 +0000
Message-ID: <150251.patch.f691be76210d@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/f691be76210d35a15c58e53229cec69344468a31
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/clickhouse-cityhash/default.nix     | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/clickhouse-cityhash/default.nix b/pkgs/development/python-modules/clickhouse-cityhash/default.nix
index 4e632cb34038..6e543986b82c 100644
--- a/pkgs/development/python-modules/clickhouse-cityhash/default.nix
+++ b/pkgs/development/python-modules/clickhouse-cityhash/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , setuptools
 }:
 
@@ -8,9 +8,11 @@ buildPythonPackage rec {
   pname = "clickhouse-cityhash";
   version = "1.0.2.3";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0z8nl0ly2p1h6nygwxs6y40q8y424w40fkjv3jyf8vvcg4h7sdrg";
+  src = fetchFromGitHub {
+     owner = "xzkostyan";
+     repo = "python-cityhash";
+     rev = "1.0.2.3";
+     sha256 = "0b6w0cp66y5d600srp1hp7ibmywac6aymmldksl8swl5jvb9rffg";
   };
 
   propagatedBuildInputs = [ setuptools ];
