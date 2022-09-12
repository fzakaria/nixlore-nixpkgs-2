From: "Norbert Melzer" <timmelzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/paperless: Use system timezone by default, if set"
Date: Mon, 12 Sep 2022 06:18:18 +0000
Message-ID: <190882.patch.d56915ce7962@nixpkgs.nixlore.dev>
In-Reply-To: <190882@nixpkgs.nixlore.dev>
References: <190882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190882/commits/d56915ce7962826a58d2f2eee1169f478202bd6f
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkOverride` only works on the option level, not for names in a set if
the option is of type set.

Therefore this commit breaks peoples configurations.

This reverts commit 81a17f7352bd7acc438c298f317c190d2fbdcc35.
---
 nixos/modules/services/misc/paperless.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 0a62af95f8f1..b96b66c01650 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -18,11 +18,9 @@ let
     GUNICORN_CMD_ARGS = "--bind=${cfg.address}:${toString cfg.port}";
   } // (
     lib.mapAttrs (_: toString) cfg.extraConfig
-  ) // optionalAttrs (config.time.timeZone != null) {
-    PAPERLESS_TIME_ZONE = lib.mkDefault config.time.timeZone;
-  } // optionalAttrs enableRedis {
+  ) // (optionalAttrs enableRedis {
     PAPERLESS_REDIS = "unix://${redisServer.unixSocket}";
-  };
+  });
 
   manage = let
     setupEnv = lib.concatStringsSep "\n" (mapAttrsToList (name: val: "export ${name}=\"${val}\"") env);
