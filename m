From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/smokeping: Don't listen on all interfaces by default.
Date: Mon, 01 Nov 2021 15:01:39 +0000
Message-ID: <144127.patch.4eee911b3fed@nixpkgs.nixlore.dev>
In-Reply-To: <144127@nixpkgs.nixlore.dev>
References: <144127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144127/commits/4eee911b3fed0c34df1c5407f4239b24161493c7
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, NixOS services are configured such that by default
they are not exposed to the Internet for security, see #100192.
---
 nixos/modules/services/networking/smokeping.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
index bc52d35c730c..076469a15415 100644
--- a/nixos/modules/services/networking/smokeping.nix
+++ b/nixos/modules/services/networking/smokeping.nix
@@ -174,7 +174,7 @@ in
       };
       host = mkOption {
         type = types.nullOr types.str;
-        default = null;
+        default = "localhost";
         example = "192.0.2.1"; # rfc5737 example IP for documentation
         description = ''
           Host/IP to bind to for the web server.
