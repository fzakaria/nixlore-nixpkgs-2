From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update nixos/modules/system/boot/binfmt.nix
Date: Sun, 24 Oct 2021 20:08:18 +0000
Message-ID: <142778.patch.abc5a40d39b9@nixpkgs.nixlore.dev>
In-Reply-To: <142778@nixpkgs.nixlore.dev>
References: <142778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142778/commits/abc5a40d39b91f059a706f058513e1ee781e5997
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: markuskowa <markus.kowalewski@gmail.com>
---
 nixos/modules/system/boot/binfmt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index a846456c36d6..fe6a4e071605 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -248,7 +248,7 @@ in {
         description = ''
           List of systems to emulate. Will also configure Nix to
           support your new systems.
-          Be careful as a build can execute all emulated systems at the same time.
+          Warning: the builder can execute all emulated systems within the same build, which introduces impurities in the case of cross compilation.
           In case of cross compilation this introduces impurity.
         '';
         type = types.listOf types.str;
