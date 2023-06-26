From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mautrix-telegram: drop mautrix override
Date: Mon, 26 Jun 2023 13:20:00 +0000
Message-ID: <239927.patch.5bfe80b36e17@nixpkgs.nixlore.dev>
In-Reply-To: <239927@nixpkgs.nixlore.dev>
References: <239927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239927/commits/5bfe80b36e176661ba4ddc20f2fbdc7d0c3aaf45
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-telegram/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index f2ef7060eabb..6caff9c3e3d0 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -17,14 +17,6 @@ let
         };
         doCheck = false;
       });
-      mautrix = super.mautrix.overridePythonAttrs (oldAttrs: rec {
-        version = "0.20.0";
-        src = oldAttrs.src.override {
-          rev = "refs/tags/v${version}";
-          hash = "sha256-op28CGpJBcCBiy0WXboaf4JeNRIMX6653QkAV6XW/yI=";
-        };
-        doCheck = false;
-      });
     };
   };
 in
