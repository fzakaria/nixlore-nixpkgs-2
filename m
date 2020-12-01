From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iwd: don't include testing tools by default
Date: Tue, 01 Dec 2020 08:57:45 +0000
Message-ID: <105559.patch.711ca9060345@nixpkgs.nixlore.dev>
In-Reply-To: <105559@nixpkgs.nixlore.dev>
References: <105559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105559/commits/711ca90603454dcea087c25edb381bc0fa3ec20f
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hide the testing tools behind a flag. They blow up the closure
size by a huge factor.
---
 pkgs/os-specific/linux/iwd/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
index adf37a1b71b6..d42ed5711aa5 100644
--- a/pkgs/os-specific/linux/iwd/default.nix
+++ b/pkgs/os-specific/linux/iwd/default.nix
@@ -9,6 +9,8 @@
 , readline
 , openssl
 , python3Packages
+
+, withTestingTools ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -60,8 +62,9 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  postInstall = ''
+  postInstall = stdenv.lib.optionalString withTestingTools ''
     cp -a test/* $out/bin/
+  '' + ''
     mkdir -p $out/share
     cp -a doc $out/share/
     cp -a README AUTHORS TODO $out/share/doc/
