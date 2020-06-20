From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] apple: wrap hardware.facetimehd option
Date: Sat, 20 Jun 2020 11:10:38 +0000
Message-ID: <91160.patch.9b3e42be63b5@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/9b3e42be63b5f4553ca7747643447ba6dd4e50ad
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 apple/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/apple/default.nix b/apple/default.nix
index 903588360eca..723732228a9e 100644
--- a/apple/default.nix
+++ b/apple/default.nix
@@ -1,6 +1,8 @@
 { config, lib, ... }:
 
 {
-  hardware.facetimehd.enable = lib.mkDefault (config.nixpkgs.config.allowUnfree or false);
+  hardware.facetimehd.enable = lib.mkDefault
+    (config.nixpkgs.config.allowUnfree or false);
+
   services.mbpfan.enable = lib.mkDefault true;
 }
