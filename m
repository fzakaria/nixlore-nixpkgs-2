From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socket-vmnet: pass every makeFlags element to make install
Date: Sun, 13 Dec 2026 05:09:09 +0000
Message-ID: <601690.patch.6456db9d51b4@nixpkgs.nixlore.dev>
In-Reply-To: <601690@nixpkgs.nixlore.dev>
References: <601690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601690/commits/6456db9d51b431f09cd76351acbbcafde6404727
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socket-vmnet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/socket-vmnet/package.nix b/pkgs/by-name/so/socket-vmnet/package.nix
index 678569b83e1f..4aca2ad79f1b 100644
--- a/pkgs/by-name/so/socket-vmnet/package.nix
+++ b/pkgs/by-name/so/socket-vmnet/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    make PREFIX=$out $makeFlags install.{bin,doc}
+    make PREFIX=$out "''${makeFlags[@]}" install.{bin,doc}
 
     runHook postInstall
   '';
