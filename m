From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python39Packages.websockify: update meta, add import check
Date: Thu, 19 Aug 2021 01:47:21 +0000
Message-ID: <134750.patch.58dcdf34fa5d@nixpkgs.nixlore.dev>
In-Reply-To: <134750@nixpkgs.nixlore.dev>
References: <134750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134750/commits/58dcdf34fa5dc3cdcdc7891db3bf42f7b23e3c0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/websockify/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/websockify/default.nix b/pkgs/development/python-modules/websockify/default.nix
index af1cb3260475..e1f311ba027b 100644
--- a/pkgs/development/python-modules/websockify/default.nix
+++ b/pkgs/development/python-modules/websockify/default.nix
@@ -15,10 +15,15 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ numpy ];
 
+  # Ran 0 tests in 0.000s
+  doCheck = false;
+
+  pythonImportsCheck = [ "websockify" ];
+
   meta = with lib; {
     description = "WebSockets support for any application/server";
     homepage = "https://github.com/kanaka/websockify";
     license = licenses.lgpl3;
+    maintainers = with maintainers; [ ];
   };
-
 }
