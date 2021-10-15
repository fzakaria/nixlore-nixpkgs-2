From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] pythonPackages.pycangjie: disable python2
Date: Fri, 15 Oct 2021 19:20:40 +0000
Message-ID: <141794.patch.e4ed381c9498@nixpkgs.nixlore.dev>
In-Reply-To: <141794@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794/commits/e4ed381c94983ea8c455e97ab8fc37cde9807da0
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycangjie/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycangjie/default.nix b/pkgs/development/python-modules/pycangjie/default.nix
index 1f7ccde2576b..5e35470b136f 100644
--- a/pkgs/development/python-modules/pycangjie/default.nix
+++ b/pkgs/development/python-modules/pycangjie/default.nix
@@ -1,5 +1,5 @@
 { lib, fetchurl, bash, autoconf, automake, libtool, pkg-config, libcangjie
-, sqlite, buildPythonPackage, cython
+, sqlite, buildPythonPackage, cython, isPy3k
 }:
 
 let
@@ -7,6 +7,7 @@ let
 in buildPythonPackage {
   pname = "pycangjie";
   version = "1.3_rev_${rev}";
+  disabled = !isPy3k;
   format = "other";
 
   src = fetchurl {
