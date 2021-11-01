From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/smokeping: Add host option.
Date: Mon, 01 Nov 2021 15:01:35 +0000
Message-ID: <144127.patch.d06442eefe9c@nixpkgs.nixlore.dev>
In-Reply-To: <144127@nixpkgs.nixlore.dev>
References: <144127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144127/commits/d06442eefe9c54a4fc8e1f13a342294e4d7c6dad
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows setting smokeping to not listen on the public Internet.
---
 nixos/modules/services/networking/smokeping.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
index 6b550f4d0005..8b13e36c6f30 100644
--- a/nixos/modules/services/networking/smokeping.nix
+++ b/nixos/modules/services/networking/smokeping.nix
@@ -167,6 +167,17 @@ in
         defaultText = literalExpression "pkgs.smokeping";
         description = "Specify a custom smokeping package";
       };
+      host = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "192.0.2.1"; # rfc5737 example IP for documentation
+        description = ''
+          Host/IP to bind to for the web server.
+
+          Setting it to <literal>null</literal> skips passing the -h option to thttpd,
+          which makes it bind to all interfaces.
+        '';
+      };
       port = mkOption {
         type = types.int;
         default = 8081;
@@ -325,6 +336,7 @@ in
           [ "-u ${cfg.user}" ]
           [ ''-c "**.fcgi"'' ]
           [ "-d ${smokepingHome}" ]
+          (lib.optional (cfg.host != null) "-h ${cfg.host}")
           [ "-p ${builtins.toString cfg.port}" ]
           [ "-D -nos" ]
         ]);
