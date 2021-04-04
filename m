From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add upstreams examples
Date: Sun, 04 Apr 2021 06:22:29 +0000
Message-ID: <118446.patch.de4b124a22bf@nixpkgs.nixlore.dev>
In-Reply-To: <118446@nixpkgs.nixlore.dev>
References: <118446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118446/commits/de4b124a22bfeede2a528ad1b6c09159730ac384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not fully sure if they are fully correct but they deployed the right syntax.
---
 nixos/modules/services/web-servers/nginx/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 6c8341c1115f..121a67140c72 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -662,6 +662,7 @@ in
                 Defines the address and other parameters of the upstream servers.
               '';
               default = {};
+              example = { "127.0.0.1:8000" = {}; };
             };
             extraConfig = mkOption {
               type = types.lines;
@@ -676,6 +677,13 @@ in
           Defines a group of servers to use as proxy target.
         '';
         default = {};
+        example = {
+          "backend_server" = {
+          servers = { "127.0.0.1:8000" = {}; };
+          extraConfig = ''
+            keepalive 16;
+          '';
+        };
       };
 
       virtualHosts = mkOption {
