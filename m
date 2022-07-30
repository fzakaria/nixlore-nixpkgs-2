From: "Raphael Das Gupta" <github.com@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] kmymoney: avoid hardcoding libpython version
Date: Sat, 30 Jul 2022 14:33:47 +0000
Message-ID: <183973.patch.11dadbfba091@nixpkgs.nixlore.dev>
In-Reply-To: <183973@nixpkgs.nixlore.dev>
References: <183973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183973/commits/11dadbfba09140429190b6b9b59aab0439913c81
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Apply suggestions from code review)

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/office/kmymoney/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
index dd0eb53718f3..6ece2094ab46 100644
--- a/pkgs/applications/office/kmymoney/default.nix
+++ b/pkgs/applications/office/kmymoney/default.nix
@@ -11,6 +11,7 @@
 # Needed for running tests:
 , qtbase, xvfb-run
 
+, python3
 , python3Packages
 }:
 
@@ -66,7 +67,7 @@ stdenv.mkDerivation rec {
   # libpython is required by the python interpreter embedded in kmymoney, so we
   # need to explicitly tell autoPatchelf about it.
   postFixup = ''
-    patchelf --debug --add-needed libpython3.10.so \
+    patchelf --debug --add-needed libpython${python3.pythonVersion}.so \
       "$out/bin/.kmymoney-wrapped"
   '';
 
