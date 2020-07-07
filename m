From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fontconfig: fix emojis with penultimate enabled
Date: Tue, 07 Jul 2020 12:30:16 +0000
Message-ID: <92571.patch.ca95f3a9a117@nixpkgs.nixlore.dev>
In-Reply-To: <92571@nixpkgs.nixlore.dev>
References: <92571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92571/commits/ca95f3a9a117e4040127e9d385820b908d5dd98a
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the 'fonts.fontconfig.defaultFonts.emoji' option not
being applied when penultimate is enabled.
---
 nixos/modules/config/fonts/fontconfig-penultimate.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/fonts/fontconfig-penultimate.nix b/nixos/modules/config/fonts/fontconfig-penultimate.nix
index 7e311a21acf6..2550d38cea37 100644
--- a/nixos/modules/config/fonts/fontconfig-penultimate.nix
+++ b/nixos/modules/config/fonts/fontconfig-penultimate.nix
@@ -153,6 +153,8 @@ let
 
       ${genDefault cfg.defaultFonts.monospace "monospace"}
 
+      ${genDefault cfg.defaultFonts.emoji "emoji"}
+
     </fontconfig>
   '';
 
