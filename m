From: "Hideaki Kawai" <kayhide@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Call hooks
Date: Sat, 25 Feb 2023 12:36:55 +0000
Message-ID: <218239.patch.8bed881cb17e@nixpkgs.nixlore.dev>
In-Reply-To: <218239@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239/commits/8bed881cb17e1d4e8dec357c58be371e6fbb4ac0
X-GitHub-Login: kayhide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/xcrysden/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/science/chemistry/xcrysden/default.nix b/pkgs/applications/science/chemistry/xcrysden/default.nix
index fec9720b425d..529a6057f27c 100644
--- a/pkgs/applications/science/chemistry/xcrysden/default.nix
+++ b/pkgs/applications/science/chemistry/xcrysden/default.nix
@@ -44,15 +44,23 @@ gcc8Stdenv.mkDerivation rec {
   ];
 
   configurePhase = ''
+    runHook preConfigure
+
     # `bwidget` source code is required to build xcrysden.
     # If it is not existing, the build script tries to download it and fails.
     cp ${bwidget.src} external/src/${bwidget.tgz}
 
     cp system/Make.sys-shared Make.sys
+
+    runHook postConfigure
   '';
 
   buildPhase = ''
+    runHook preBuild
+
     make all
+
+    runHook postBuild
   '';
 
   makeFlags = [ "prefix=$(out)" ];
