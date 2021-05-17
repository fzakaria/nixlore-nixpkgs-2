From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockbook: mark as broken
Date: Mon, 17 May 2021 15:16:21 +0000
Message-ID: <123374.patch.35dcb0fe1661@nixpkgs.nixlore.dev>
In-Reply-To: <123374@nixpkgs.nixlore.dev>
References: <123374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123374/commits/35dcb0fe1661bc23e7f449eee936a89b7e5f3274
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: 1000101 <b1000101@pm.me>
---
 pkgs/servers/blockbook/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
index 5ab10af18c03..8d75b89d0d8a 100644
--- a/pkgs/servers/blockbook/default.nix
+++ b/pkgs/servers/blockbook/default.nix
@@ -65,5 +65,8 @@ buildGoModule rec {
     license = licenses.agpl3;
     maintainers = with maintainers; [ mmahut _1000101 ];
     platforms = platforms.unix;
+    # go dependency tecbot/gorocksdb requires rocksdb 5.x but nixpkgs has only rocksdb 6.x
+    # issue in upstream can be tracked here: https://github.com/trezor/blockbook/issues/617
+    broken = true;
   };
 }
