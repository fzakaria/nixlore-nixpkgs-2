From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shadowsocks: wait for nginx to prevent race condition
Date: Sun, 28 May 2023 23:38:13 +0000
Message-ID: <234704.patch.0f7dc597a19e@nixpkgs.nixlore.dev>
In-Reply-To: <234704@nixpkgs.nixlore.dev>
References: <234704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234704/commits/0f7dc597a19efbcbb7aacb66dae389dfc8b6e265
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7d621d6be533025270fcb59fd65445a789233648)
---
 nixos/tests/shadowsocks/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/shadowsocks/common.nix b/nixos/tests/shadowsocks/common.nix
index 8cbbc3f20684..82a63771b03a 100644
--- a/nixos/tests/shadowsocks/common.nix
+++ b/nixos/tests/shadowsocks/common.nix
@@ -69,6 +69,7 @@ import ../make-test-python.nix ({ pkgs, lib, ... }: {
       start_all()
 
       server.wait_for_unit("shadowsocks-libev.service")
+      server.wait_for_unit("nginx.service")
       client.wait_for_unit("shadowsocks-client.service")
 
       client.fail(
