From: "rxiao" <ran.xiao@silverpond.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3.pkgs.tables: fix build
Date: Tue, 11 Apr 2023 06:43:52 +0000
Message-ID: <225694.patch.97c29cb888f4@nixpkgs.nixlore.dev>
In-Reply-To: <225694@nixpkgs.nixlore.dev>
References: <225694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225694/commits/97c29cb888f4eea442b7939378bd170857767bdc
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tables/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tables/default.nix b/pkgs/development/python-modules/tables/default.nix
index cb6670c785db..ea48303d9807 100644
--- a/pkgs/development/python-modules/tables/default.nix
+++ b/pkgs/development/python-modules/tables/default.nix
@@ -16,6 +16,7 @@
   # Test inputs
 , python
 , pytest
+, py-cpuinfo
 }:
 
 buildPythonPackage rec {
@@ -42,9 +43,10 @@ buildPythonPackage rec {
   ];
   propagatedBuildInputs = [
     blosc2
+    py-cpuinfo
     numpy
     numexpr
-    packaging  # uses packaging.version at runtime
+    packaging # uses packaging.version at runtime
   ];
 
   # When doing `make distclean`, ignore docs
