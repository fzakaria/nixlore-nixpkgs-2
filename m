From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rshim: fix shell escape
Date: Mon, 15 May 2023 12:10:37 +0000
Message-ID: <232031.patch.6852dc235978@nixpkgs.nixlore.dev>
In-Reply-To: <232031@nixpkgs.nixlore.dev>
References: <232031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232031/commits/6852dc2359784c34941270d3f9532b0d7cfcd225
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using escapeShellArg does not make sense here because (a) it turned the
list into a string, so the entire service failed and (b) because systemd
does not use the same escaping mechanism as bash.
---
 nixos/modules/services/misc/rshim.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/rshim.nix b/nixos/modules/services/misc/rshim.nix
index 169f1fa5793b..0fef2cc228c9 100644
--- a/nixos/modules/services/misc/rshim.nix
+++ b/nixos/modules/services/misc/rshim.nix
@@ -3,11 +3,11 @@
 let
   cfg = config.services.rshim;
 
-  rshimCommand = lib.escapeShellArgs ([ "${cfg.package}/bin/rshim" ]
+  rshimCommand = [ "${cfg.package}/bin/rshim" ]
     ++ lib.optionals (cfg.backend != null) [ "--backend ${cfg.backend}" ]
     ++ lib.optionals (cfg.device != null) [ "--device ${cfg.device}" ]
     ++ lib.optionals (cfg.index != null) [ "--index ${builtins.toString cfg.index}" ]
-    ++ [ "--log-level ${builtins.toString cfg.log-level}" ])
+    ++ [ "--log-level ${builtins.toString cfg.log-level}" ]
   ;
 in
 {
