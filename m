From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginx: disable reuseport for h3
Date: Thu, 06 May 2021 04:28:42 +0000
Message-ID: <121880.patch.122331d2b9ce@nixpkgs.nixlore.dev>
In-Reply-To: <121880@nixpkgs.nixlore.dev>
References: <121880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121880/commits/122331d2b9ce43b39c566270de6c7c84f398525a
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not possible to use reuseport among multiple
server instances.

Upstream bug (closed, rightfully - works as intended)
https://trac.nginx.org/nginx/ticket/2179
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 206cc68b5e88..2dc5160007de 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -252,7 +252,7 @@ let
           + ";"
           + (if ssl && vhost.http3 then ''
           # UDP listener for **QUIC+HTTP/3
-          listen ${addr}:${toString port} http3 reuseport;
+          listen ${addr}:${toString port} http3;
           # Advertise that HTTP/3 is available
           add_header Alt-Svc 'h3-29=":443"; ma=86400';
           # Sent when QUIC was used
