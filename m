From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "Revert "nixos/tests/installer: test relative paths in initrd secrets""
Date: Tue, 17 Jan 2023 22:53:35 +0000
Message-ID: <211295.patch.b139c467e968@nixpkgs.nixlore.dev>
In-Reply-To: <211295@nixpkgs.nixlore.dev>
References: <211295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211295/commits/b139c467e968c3d84422e0f3198214beac120e77
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8d45d82c71b91872e853f0bce3ed69993508ec5e.

The tests shold pass now that systemd-boot handles failures in initrd
for older boot entries.
---
 nixos/tests/installer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 50b85560e12c..3adfa979edcc 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -51,7 +51,7 @@ let
           boot.loader.systemd-boot.enable = true;
         ''}
 
-        boot.initrd.secrets."/etc/secret" = /etc/nixos/secret;
+        boot.initrd.secrets."/etc/secret" = ./secret;
 
         users.users.alice = {
           isNormalUser = true;
