From: "fasheng" <fasheng@fasheng.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashcat: Fix OpenCL support for ROCm
Date: Mon, 22 Feb 2021 02:20:55 +0000
Message-ID: <113968.patch.c1d56239b8fb@nixpkgs.nixlore.dev>
In-Reply-To: <113968@nixpkgs.nixlore.dev>
References: <113968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113968/commits/c1d56239b8fb7754c71ebf6f85cac98d188ffc0b
X-GitHub-Login: fasheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix OpenCL issue like darktable did.

Confirm that `hashcat -b -m 2500` can be successfully executed on
ROCm/RX 580.
---
 pkgs/tools/security/hashcat/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/security/hashcat/default.nix b/pkgs/tools/security/hashcat/default.nix
index 20b5aed39320..173fdc8b18d2 100644
--- a/pkgs/tools/security/hashcat/default.nix
+++ b/pkgs/tools/security/hashcat/default.nix
@@ -26,6 +26,12 @@ stdenv.mkDerivation rec {
     "USE_SYSTEM_XXHASH=1"
   ];
 
+  preFixup = ''
+    for f in $out/share/hashcat/OpenCL/*.cl; do
+      sed "s|#include \"\(.*\)\"|#include \"$out/share/hashcat/OpenCL/\1\"|g" -i "$f"
+    done
+  '';
+
   postFixup = ''
     wrapProgram $out/bin/hashcat --prefix LD_LIBRARY_PATH : ${ocl-icd}/lib
   '';
