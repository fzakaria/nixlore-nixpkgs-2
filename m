From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixed from feedback
Date: Mon, 21 Sep 2020 02:20:51 +0000
Message-ID: <98365.patch.ec9ec3337581@nixpkgs.nixlore.dev>
In-Reply-To: <98365@nixpkgs.nixlore.dev>
References: <98365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98365/commits/ec9ec3337581f6129d8e8dba8fd363e93f073f0b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/f3/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/f3/default.nix b/pkgs/tools/filesystems/f3/default.nix
index 5f9458d4f30b..e8d60f835bf0 100644
--- a/pkgs/tools/filesystems/f3/default.nix
+++ b/pkgs/tools/filesystems/f3/default.nix
@@ -35,7 +35,10 @@ stdenv.mkDerivation rec {
   ++ lib.optional stdenv.isLinux "extra"; # f3brew, f3fix, f3probe
 
   installFlags = [
-    "PREFIX=$(out)"
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  installTargets = [
     "install"
   ]
   ++ lib.optional stdenv.isLinux "install-extra";
@@ -48,7 +51,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Fight Flash Fraud";
     homepage = "http://oss.digirati.com.br/f3/";
-    license = licenses.gpl2;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ makefu ];
   };
 }
