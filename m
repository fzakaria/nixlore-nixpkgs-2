From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/initrd-ssh: fix handling of store paths
Date: Sun, 28 Jun 2020 23:11:43 +0000
Message-ID: <91744.patch.220ef944aa50@nixpkgs.nixlore.dev>
In-Reply-To: <91744@nixpkgs.nixlore.dev>
References: <91744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91744/commits/220ef944aa50c274be18773922ed630778f02079
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-ssh.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index f7ef26103709..bf1dedf087c4 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -103,11 +103,10 @@ in
   config = let
     # Nix complains if you include a store hash in initrd path names, so
     # as an awful hack we drop the first character of the hash.
-    initrdKeyPath = path: if isString path
-      then path
+    initrdKeyPath = path: builtins.unsafeDiscardStringContext (
+      if isString path then path
       else let name = builtins.baseNameOf path; in
-        builtins.unsafeDiscardStringContext ("/etc/ssh/" +
-          substring 1 (stringLength name) name);
+        "/etc/ssh/" + substring 1 (stringLength name) name);
 
     sshdCfg = config.services.openssh;
 
