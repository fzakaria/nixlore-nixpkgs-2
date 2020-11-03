From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/37] pythonPackages.cairocffi: fix expression
Date: Tue, 03 Nov 2020 11:05:49 +0000
Message-ID: <102613.patch.59f09cac933c@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/59f09cac933c83a6373c93b8d4909259e8289431
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cairocffi/generic.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cairocffi/generic.nix b/pkgs/development/python-modules/cairocffi/generic.nix
index d1b2b80c9008..3d8f40f5e54b 100644
--- a/pkgs/development/python-modules/cairocffi/generic.nix
+++ b/pkgs/development/python-modules/cairocffi/generic.nix
@@ -23,8 +23,12 @@ buildPythonPackage rec {
     fontDirectories = [ freefont_ttf ];
   };
 
+  buildInputs = [
+    cairo
+  ];
+
   checkInputs = [ pytest pytestrunner glibcLocales ];
-  requiredPythonModules = [ cairo cffi ] ++ lib.optional withXcffib xcffib;
+  requiredPythonModules = [ cffi ] ++ lib.optional withXcffib xcffib;
 
   checkPhase = ''
     py.test $out/${python.sitePackages}
