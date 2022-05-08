From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/boot: disable TSC in biosUsb to fix intermittent failure
Date: Sun, 08 May 2022 13:33:57 +0000
Message-ID: <172059.patch.9468cef57256@nixpkgs.nixlore.dev>
In-Reply-To: <172059@nixpkgs.nixlore.dev>
References: <172059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172059/commits/9468cef572562725a90531eb3db58296c7933c46
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/boot.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index ec2a9f6527c9..28300971cbb2 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -114,8 +114,15 @@ in {
       cdrom = "${iso}/iso/${iso.isoName}";
     };
 
-    biosUsb = makeBootTest "bios-usb" {
+    biosUsb = let
+      # disable the TSC timer to prevent https://github.com/NixOS/nixpkgs/issues/170803
+      seabiosNoTSC = pkgs.seabios.override {
+        csm = false;
+        tsc = false;
+      };
+    in makeBootTest "bios-usb" {
       usb = "${iso}/iso/${iso.isoName}";
+      bios = "${seabiosNoTSC}/bios.bin";
     };
 
     biosNetboot = makeNetbootTest "bios" {};
