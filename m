From: "Maximilian Wende" <dasisdormax@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] astc-encoder: limit to 64-bit target architectures
Date: Mon, 11 Apr 2022 14:03:17 +0000
Message-ID: <168278.patch.597ebfcae251@nixpkgs.nixlore.dev>
In-Reply-To: <168278@nixpkgs.nixlore.dev>
References: <168278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168278/commits/597ebfcae25188cb7a1de01c99f88299323c545e
X-GitHub-Login: dasisdormax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mark this package as supported only on 64 bit architectures, as the build fails for 32 bit targets. Maybe this can be fixed in the future
---
 pkgs/tools/graphics/astc-encoder/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/graphics/astc-encoder/default.nix b/pkgs/tools/graphics/astc-encoder/default.nix
index 8e7f71e68a47..e2af1494874b 100644
--- a/pkgs/tools/graphics/astc-encoder/default.nix
+++ b/pkgs/tools/graphics/astc-encoder/default.nix
@@ -73,5 +73,6 @@ gccStdenv.mkDerivation rec {
     platforms = platforms.unix;
     license = licenses.asl20;
     maintainers = with maintainers; [ dasisdormax ];
+    broken = !gccStdenv.is64bit;
   };
 }
