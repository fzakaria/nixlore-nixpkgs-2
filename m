From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-run: provide meta
Date: Sun, 16 Oct 2022 12:44:44 +0000
Message-ID: <196273.patch.a2e8957a4f49@nixpkgs.nixlore.dev>
In-Reply-To: <196273@nixpkgs.nixlore.dev>
References: <196273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196273/commits/a2e8957a4f496dc06450887d766a82f8e79060d4
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nix/issues/4527
---
 pkgs/games/steam/fhsenv.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 78877c8b0d8a..0a2a1fb0dc5d 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -293,5 +293,10 @@ in buildFHSUserEnv rec {
       ${fixBootstrap}
       exec -- "$run" "$@"
     '';
+
+    meta = steam.meta // {
+      description = "Run commands in the same FHS environment that is used for Steam";
+      name = "steam-run";
+    };
   };
 }
