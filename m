From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.frozendict: 1.2 -> 2.0.3
Date: Mon, 26 Apr 2021 12:33:03 +0000
Message-ID: <120737.patch.f532d682e48d@nixpkgs.nixlore.dev>
In-Reply-To: <120737@nixpkgs.nixlore.dev>
References: <120737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120737/commits/f532d682e48dffe0b2485eb8a5ecf40cb9dbd799
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/frozendict/default.nix        | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/frozendict/default.nix b/pkgs/development/python-modules/frozendict/default.nix
index e172f3815b7e..0a6c4dc2cb54 100644
--- a/pkgs/development/python-modules/frozendict/default.nix
+++ b/pkgs/development/python-modules/frozendict/default.nix
@@ -1,19 +1,23 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, fetchFromGitHub, isPy3k }:
 
 buildPythonPackage rec {
   pname = "frozendict";
-  version = "1.2";
+  version = "2.0.3";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0ibf1wipidz57giy53dh7mh68f2hz38x8f4wdq88mvxj5pr7jhbp";
+  src = fetchFromGitHub {
+    owner = "Marco-Sulla";
+    repo = "python-${pname}";
+    rev = "v${version}";
+    sha256 = "0qvh36pdcsv0w963fwb1f6zlzwngjxyy6zd3n5925cgxaqxn54gj";
   };
 
+  disabled = !isPy3k;
+
   # frozendict does not come with tests
   doCheck = false;
 
   meta = with lib; {
-    homepage = "https://github.com/slezica/python-frozendict";
+    homepage = "https://github.com/Marco-Sulla/python-frozendict";
     description = "An immutable dictionary";
     license = licenses.mit;
   };
