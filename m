From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] nixos/boot/external: add @raitobezarius as maintainer and allow initrd secrets
Date: Mon, 09 May 2022 19:16:34 +0000
Message-ID: <172237.patch.980f50124f6b@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237/commits/980f50124f6b0b611c348aaa96292ffca0f25b37
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/external/external.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/external/external.nix b/nixos/modules/system/boot/loader/external/external.nix
index 86f4eaaeba46..300870430866 100644
--- a/nixos/modules/system/boot/loader/external/external.nix
+++ b/nixos/modules/system/boot/loader/external/external.nix
@@ -7,7 +7,7 @@ let
 in
 {
   meta = {
-    maintainers = with maintainers; [ cole-h grahamc ];
+    maintainers = with maintainers; [ cole-h grahamc raitobezarius ];
     # Don't edit the docbook xml directly, edit the md and generate it:
     # `pandoc external.md -t docbook --top-level-division=chapter --extract-media=media -f markdown+smart > external.xml`
     doc = ./external.xml;
@@ -30,7 +30,7 @@ in
     boot.loader = {
       grub.enable = mkDefault false;
       systemd-boot.enable = mkDefault false;
-      supportsInitrdSecrets = false;
+      supportsInitrdSecrets = mkDefault false;
     };
 
     system.build.installBootLoader = cfg.installHook;
