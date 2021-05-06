From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginx: fix alt-svc for h3
Date: Thu, 06 May 2021 04:28:41 +0000
Message-ID: <121880.patch.0f31fb2db25a@nixpkgs.nixlore.dev>
In-Reply-To: <121880@nixpkgs.nixlore.dev>
References: <121880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121880/commits/0f31fb2db25a11a27e0cde0cb1f3b27f8b17b49e
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index d811879b7b1e..206cc68b5e88 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -254,7 +254,7 @@ let
           # UDP listener for **QUIC+HTTP/3
           listen ${addr}:${toString port} http3 reuseport;
           # Advertise that HTTP/3 is available
-          add_header Alt-Svc 'h3=":443"';
+          add_header Alt-Svc 'h3-29=":443"; ma=86400';
           # Sent when QUIC was used
           add_header QUIC-Status $quic;
           '' else "");
