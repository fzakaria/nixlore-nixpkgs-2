From: "Philipp Adolf" <adolf@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: fix typo in platforms.nix
Date: Thu, 11 Feb 2021 08:24:57 +0000
Message-ID: <112733.patch.408ae0b13a26@nixpkgs.nixlore.dev>
In-Reply-To: <112733@nixpkgs.nixlore.dev>
References: <112733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112733/commits/408ae0b13a2698925a822532b4effdf8d0abf1a6
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 9c213398b312e0f0bb9cdf05090fd20223a82ad0 kernelPreferBuiltin was
moved/renamed to linux-kernel.preferBuiltin. However, for
armv7l-hf-multiplatform the new option was written with an uppercase P,
which made the kernel build process ignore it.
---
 lib/systems/platforms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index f399c1873f5e..3bf90cd0cafb 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -300,7 +300,7 @@ rec {
       baseConfig = "multi_v7_defconfig";
       DTB = true;
       autoModules = true;
-      PreferBuiltin = true;
+      preferBuiltin = true;
       target = "zImage";
       extraConfig = ''
         # Serial port for Raspberry Pi 3. Upstream forgot to add it to the ARMv7 defconfig.
