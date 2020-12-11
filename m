From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parsimonious: excluding unpredictable tests
Date: Fri, 11 Dec 2020 20:21:06 +0000
Message-ID: <106682.patch.9da0c51027b3@nixpkgs.nixlore.dev>
In-Reply-To: <106682@nixpkgs.nixlore.dev>
References: <106682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106682/commits/9da0c51027b3d09a607044fe0fd3dce2a9044e2e
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsimonious/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/parsimonious/default.nix b/pkgs/development/python-modules/parsimonious/default.nix
index 69e6d1d2bb2c..25d87a7f2f1f 100644
--- a/pkgs/development/python-modules/parsimonious/default.nix
+++ b/pkgs/development/python-modules/parsimonious/default.nix
@@ -17,6 +17,9 @@ buildPythonPackage rec {
   checkInputs = [ nose ];
   propagatedBuildInputs = [ six ];
 
+  # performance tests tend to fail sometimes
+  NOSE_EXCLUDE = "test_benchmarks";
+
   meta = with stdenv.lib; {
     homepage = "https://github.com/erikrose/parsimonious";
     description = "Fast arbitrary-lookahead parser written in pure Python";
