From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c2pk: remove unit tests from output
Date: Sat, 30 Sep 2023 13:07:15 +0000
Message-ID: <258190.patch.c883a5308937@nixpkgs.nixlore.dev>
In-Reply-To: <258190@nixpkgs.nixlore.dev>
References: <258190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258190/commits/c883a5308937b5f5cf343ea4fbdae4c150d84302
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reduces output size from 1.3GB to 960 MB
---
 pkgs/applications/science/chemistry/cp2k/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/chemistry/cp2k/default.nix b/pkgs/applications/science/chemistry/cp2k/default.nix
index 29b983cde536..f81e35995719 100644
--- a/pkgs/applications/science/chemistry/cp2k/default.nix
+++ b/pkgs/applications/science/chemistry/cp2k/default.nix
@@ -106,6 +106,7 @@ in stdenv.mkDerivation rec {
     mkdir -p $out/bin $out/share/cp2k
 
     cp exe/${arch}/* $out/bin
+    rm $out/bin/*_unittest.*
 
     for i in cp2k cp2k_shell graph; do
       wrapProgram $out/bin/$i.${cp2kVersion} \
