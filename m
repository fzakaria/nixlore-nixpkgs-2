From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spyder: mark as broken
Date: Tue, 27 Apr 2021 13:52:18 +0000
Message-ID: <120868.patch.6e0a5cbef74e@nixpkgs.nixlore.dev>
In-Reply-To: <120868@nixpkgs.nixlore.dev>
References: <120868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120868/commits/6e0a5cbef74eb734563573c3dc02e34d7f427ee8
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

watchdog version is incorrect and textdistance is missing
---
 pkgs/development/python-modules/spyder/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index 0293699a450c..a3f2e02157dc 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -46,7 +46,8 @@ buildPythonPackage rec {
     sed -i /pyqtwebengine/d setup.py
     substituteInPlace setup.py \
       --replace "pyqt5<5.13" "pyqt5" \
-      --replace "parso==0.7.0" "parso"
+      --replace "parso==0.7.0" "parso" \
+      --replace "watchdog>=0.10.3,<2.0.0" "watchdog"
   '';
 
   postInstall = ''
@@ -79,5 +80,7 @@ buildPythonPackage rec {
     license = licenses.mit;
     platforms = platforms.linux;
     maintainers = with maintainers; [ gebner ];
+    # 2021-04-27: watchdog version is incorrect and textdistance is missing
+    broken = true;
   };
 }
