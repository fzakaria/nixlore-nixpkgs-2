From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/networking/caseSensitiveRenaming: fix bash syntax
Date: Fri, 04 Aug 2023 12:35:32 +0000
Message-ID: <247109.patch.1690adc42482@nixpkgs.nixlore.dev>
In-Reply-To: <247109@nixpkgs.nixlore.dev>
References: <247109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247109/commits/1690adc424829313c5c4323770a313466f5d6ee5
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was introduced broken in 93502aa3b18db32649814fbb8341ea59ba40df5c
---
 nixos/tests/networking.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 45cc688492b5..46fc715d0891 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -1051,7 +1051,7 @@ let
       testScript = ''
         machine.succeed("udevadm settle")
         print(machine.succeed("ip link show dev enCustom"))
-        machine.wait_until_succeeds("ip link show dev enCustom | grep -q '52:54:00:12:0b:01")
+        machine.wait_until_succeeds("ip link show dev enCustom | grep -q 52:54:00:12:0b:01")
       '';
     };
   };
