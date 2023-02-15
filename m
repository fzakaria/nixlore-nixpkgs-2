From: =?utf-8?q?=D0=93=D0=BB=D0=B5=D0=BD=D0=B4=D0=B0?= <plan9git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fixed the broken path in apx
Date: Wed, 15 Feb 2023 00:33:27 +0000
Message-ID: <216407.patch.981af773ab9e@nixpkgs.nixlore.dev>
In-Reply-To: <216407@nixpkgs.nixlore.dev>
References: <216407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216407/commits/981af773ab9ea074ee6a7b989a86def203c7528c
X-GitHub-Login: 9glenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changed `/etc/apx/` to the config in the nix store to make apx work without setting up a config in /etc
---
 pkgs/tools/package-management/apx/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/apx/default.nix b/pkgs/tools/package-management/apx/default.nix
index 77fed6e67e7d..ce3696b3717a 100644
--- a/pkgs/tools/package-management/apx/default.nix
+++ b/pkgs/tools/package-management/apx/default.nix
@@ -26,6 +26,9 @@ buildGoModule rec {
     makeWrapper
     installShellFiles
   ];
+  patchPhase = ''
+    sed -i "s#/etc/apx#$out/etc/apx#g" $(find . -name "*.go")
+  '';
 
   postInstall = ''
     mkdir -p $out/etc/apx
@@ -48,6 +51,6 @@ buildGoModule rec {
     description = "The Vanilla OS package manager";
     homepage = "https://github.com/Vanilla-OS/apx";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ dit7ya ];
+    maintainers = with maintainers; [ dit7ya 9glenda ];
   };
 }
