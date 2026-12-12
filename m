From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] jmol: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:30:27 +0000
Message-ID: <601557.patch.7ff0f00f027f@nixpkgs.nixlore.dev>
In-Reply-To: <601557@nixpkgs.nixlore.dev>
References: <601557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601557/commits/7ff0f00f027fa374030dcfe34c8bfe13950225f6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jm/jmol/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/jm/jmol/package.nix b/pkgs/by-name/jm/jmol/package.nix
index dd46ece74776..ec46f4dcdeab 100644
--- a/pkgs/by-name/jm/jmol/package.nix
+++ b/pkgs/by-name/jm/jmol/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  bashNonInteractive,
   unzip,
   makeDesktopItem,
   jre8,
@@ -43,6 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-eZuRhI8r2I1kud6EG9aakWiFI6R40VDTfdQ7z/n5sJ8=";
     };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of bin/jmol and share/jmol/jmol.sh
+  buildInputs = [ bashNonInteractive ];
+
   patchPhase = ''
     sed -i -e "4s:.*:command=${jre8}/bin/java:" -e "10s:.*:jarpath=$out/share/jmol/Jmol.jar:" -e "11,21d" jmol
   '';
