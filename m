From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esptool_3: enable on Darwin
Date: Sun, 21 May 2023 09:41:34 +0000
Message-ID: <233193.patch.262ee41eff2a@nixpkgs.nixlore.dev>
In-Reply-To: <233193@nixpkgs.nixlore.dev>
References: <233193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233193/commits/262ee41eff2a5ee01a750263d8677d6ae79c9053
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flashed an esp32 with it via esphome
---
 pkgs/tools/misc/esptool/3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/esptool/3.nix b/pkgs/tools/misc/esptool/3.nix
index 48131338c51d..dcf30ea743df 100644
--- a/pkgs/tools/misc/esptool/3.nix
+++ b/pkgs/tools/misc/esptool/3.nix
@@ -68,6 +68,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/espressif/esptool";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ hexa ];
-    platforms = platforms.linux;
+    platforms = with platforms; linux ++ darwin;
   };
 }
