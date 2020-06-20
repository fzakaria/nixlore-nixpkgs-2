From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] apple/macbook-air/4: resolve tearing
Date: Sat, 20 Jun 2020 11:10:43 +0000
Message-ID: <91160.patch.2227f2c67a3c@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/2227f2c67a3c3b7b31c9133acf5ddfdf2cd60ba5
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 apple/macbook-air/4/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/apple/macbook-air/4/default.nix b/apple/macbook-air/4/default.nix
index c6ed7e67ad66..146289de41e1 100644
--- a/apple/macbook-air/4/default.nix
+++ b/apple/macbook-air/4/default.nix
@@ -1,7 +1,13 @@
+{ lib, ... }:
+
 {
   imports = [ ../. ];
 
   boot.kernelParams = [
     "acpi_backlight=vendor"
   ];
+
+  services.xserver.deviceSection = lib.mkDefault ''
+    Option "TearFree" "true"
+  '';
 }
