From: "Robert Kovacsics" <robert.kovacsics@cambridgeconsultants.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] saleae-logic-2: Fix "Error Connecting to Socket"
Date: Tue, 18 Apr 2023 18:59:37 +0000
Message-ID: <226905.patch.ac1b5deba339@nixpkgs.nixlore.dev>
In-Reply-To: <226905@nixpkgs.nixlore.dev>
References: <226905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226905/commits/ac1b5deba339478394fd4f8d0450116b757ce12c
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was it couldn't find `libcrypt.so.1` because `libxcrypt` now
provides `libcrypt.so.2`
---
 pkgs/development/tools/misc/saleae-logic-2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/saleae-logic-2/default.nix b/pkgs/development/tools/misc/saleae-logic-2/default.nix
index 6eeb47df10ab..6ffa74182fed 100644
--- a/pkgs/development/tools/misc/saleae-logic-2/default.nix
+++ b/pkgs/development/tools/misc/saleae-logic-2/default.nix
@@ -59,7 +59,7 @@ appimageTools.wrapType2 {
     alsa-lib
     at-spi2-core
     cups
-    libxcrypt
+    libxcrypt-legacy
   ];
 
   meta = with lib; {
