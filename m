From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] NixOS: Document impurity issues with boot.binfmt.emulatedSystems
Date: Sun, 24 Oct 2021 20:08:14 +0000
Message-ID: <142778.patch.8040d8ac0692@nixpkgs.nixlore.dev>
In-Reply-To: <142778@nixpkgs.nixlore.dev>
References: <142778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142778/commits/8040d8ac0692bc1ce86cf3ff41a5bd0cfb83e84f
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/binfmt.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index 2408ecc80d22..7919374f93dd 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -248,6 +248,8 @@ in {
         description = ''
           List of systems to emulate. Will also configure Nix to
           support your new systems.
+          But be careful, Nix build can execute all emulated systems.
+          In case of cross compilation this option introduces impurity issues.
         '';
         type = types.listOf types.str;
       };
