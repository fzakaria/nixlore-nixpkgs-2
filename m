From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages.termplotlib: patch gnuplot lib to be available when propogating
Date: Fri, 19 Nov 2021 23:32:34 +0000
Message-ID: <146708.patch.71e8d80aea81@nixpkgs.nixlore.dev>
In-Reply-To: <146708@nixpkgs.nixlore.dev>
References: <146708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146708/commits/71e8d80aea8177d53d5e38b29287e34b53a9e7f0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/termplotlib/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/termplotlib/default.nix b/pkgs/development/python-modules/termplotlib/default.nix
index 06432b673afd..e0907843c20a 100644
--- a/pkgs/development/python-modules/termplotlib/default.nix
+++ b/pkgs/development/python-modules/termplotlib/default.nix
@@ -18,8 +18,15 @@ buildPythonPackage rec {
     sha256 = "1qfrv2w7vb2bbjvd5lqfq57c23iqkry0pwmif1ha3asmz330rja1";
   };
 
+  postPatch = ''
+    substituteInPlace src/termplotlib/plot.py \
+      --replace '"gnuplot"' '"${gnuplot}/bin/gnuplot"'
+    substituteInPlace src/termplotlib/helpers.py \
+      --replace '"gnuplot"' '"${gnuplot}/bin/gnuplot"'
+  '';
+
   format = "pyproject";
-  checkInputs = [ pytestCheckHook numpy exdown gnuplot ];
+  checkInputs = [ pytestCheckHook numpy exdown ];
   pythonImportsCheck = [ "termplotlib" ];
 
   # there seems to be a newline in the very front of the output
