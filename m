From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] nixos/modules: timetagger: Do not use wrapped binary
Date: Sun, 20 Aug 2023 13:39:17 +0000
Message-ID: <250356.patch.a7fc4c29c445@nixpkgs.nixlore.dev>
In-Reply-To: <250356@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356/commits/a7fc4c29c445bf72a9532a29a2a5115a3425548b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/services/web-apps/timetagger.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
index 4ca2ef4f841d..a63aa135346e 100644
--- a/nixos/modules/services/web-apps/timetagger.nix
+++ b/nixos/modules/services/web-apps/timetagger.nix
@@ -72,7 +72,7 @@ in {
           TIMETAGGER_BIND = "${cfg.address}:${cfg.port}";
         };
 
-        ExecStart = "${cfg.packages}/bin/.timetagger-wrapper start";
+        ExecStart = "${cfg.packages}/bin/timetagger start";
       };
     };
   };
