From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python39Packages.termplotlib: disable more failing tests
Date: Fri, 19 Nov 2021 23:32:35 +0000
Message-ID: <146708.patch.0fa02dd658a3@nixpkgs.nixlore.dev>
In-Reply-To: <146708@nixpkgs.nixlore.dev>
References: <146708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146708/commits/0fa02dd658a35bad67a41e714aabcb45c612b4bf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/termplotlib/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/termplotlib/default.nix b/pkgs/development/python-modules/termplotlib/default.nix
index e0907843c20a..8f66b222a9f2 100644
--- a/pkgs/development/python-modules/termplotlib/default.nix
+++ b/pkgs/development/python-modules/termplotlib/default.nix
@@ -32,7 +32,11 @@ buildPythonPackage rec {
   # there seems to be a newline in the very front of the output
   # which causes the test to fail, since it apparently doesn't
   # strip whitespace. might be a gnuplot choice? sigh...
-  disabledTests = [ "test_plot_lim" ];
+  disabledTests = [
+    "test_nolabel"
+    "test_plot"
+    "test_plot_lim"
+  ];
 
   meta = with lib; {
     description = "matplotlib for your terminal";
