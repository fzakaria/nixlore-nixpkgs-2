From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/systems/platforms: remove TI_CPTS override
Date: Mon, 15 Feb 2021 16:39:51 +0000
Message-ID: <113212.patch.7b573e80516d@nixpkgs.nixlore.dev>
In-Reply-To: <113212@nixpkgs.nixlore.dev>
References: <113212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113212/commits/7b573e80516d77cb7ece1dcc969e5f35f6e79e74
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forcing the module to be builtin breaks 5.10, which wants to compile it as a
module (probably due to dependencies). There doesn't seem to be a need to have
it builtin anymore, so we can just remove the override.
---
 lib/systems/platforms.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 12d4f7f9d78b..f46e9c826a5c 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -309,9 +309,6 @@ rec {
         SERIAL_8250_EXTENDED y
         SERIAL_8250_SHARE_IRQ y
 
-        # Fix broken sunxi-sid nvmem driver.
-        TI_CPTS y
-
         # Hangs ODROID-XU4
         ARM_BIG_LITTLE_CPUIDLE n
 
