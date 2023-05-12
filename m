From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowsocks-v2ray-plugin: mark as broken
Date: Fri, 12 May 2023 17:24:38 +0000
Message-ID: <231507.patch.bd2073fcc259@nixpkgs.nixlore.dev>
In-Reply-To: <231507@nixpkgs.nixlore.dev>
References: <231507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231507/commits/bd2073fcc2599de34d125979f2d0ada2cc98a475
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build with newer Go version: https://github.com/shadowsocks/v2ray-plugin/issues/292
---
 pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix b/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix
index 1642bb2944d4..3b189b21f56f 100644
--- a/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix
+++ b/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix
@@ -19,6 +19,7 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = [ maintainers.ahrzb ];
     mainProgram = "v2ray-plugin";
+    broken = true; # build fails with go > 1.17
   };
 }
 
