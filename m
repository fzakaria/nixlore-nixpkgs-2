From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] pythonPackages.ansi2html: disable on python 2
Date: Sun, 20 Dec 2020 11:29:45 +0000
Message-ID: <107249.patch.819bfa36c702@nixpkgs.nixlore.dev>
In-Reply-To: <107249@nixpkgs.nixlore.dev>
References: <107249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107249/commits/819bfa36c7020ebf92702e7991856942ab496482
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansi2html/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansi2html/default.nix b/pkgs/development/python-modules/ansi2html/default.nix
index 76775acb1632..df115cf7c470 100644
--- a/pkgs/development/python-modules/ansi2html/default.nix
+++ b/pkgs/development/python-modules/ansi2html/default.nix
@@ -4,6 +4,8 @@ buildPythonPackage rec {
   pname = "ansi2html";
   version = "1.6.0";
 
+  disabled = !isPy3k;
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "0f124ea7efcf3f24f1f9398e527e688c9ae6eab26b0b84e1299ef7f94d92c596";
@@ -22,6 +24,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/ralphbean/ansi2html";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ davidtwco ];
-    platforms = platforms.all;
   };
 }
