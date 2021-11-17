From: "Emil Karlson" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wezterm: Mark build broken for Darwin
Date: Wed, 17 Nov 2021 08:16:16 +0000
Message-ID: <146355.patch.b3c72ce7c67b@nixpkgs.nixlore.dev>
In-Reply-To: <146355@nixpkgs.nixlore.dev>
References: <146355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146355/commits/b3c72ce7c67b388d4834ff6ae319d76136ac09b1
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linking fails on Darwin with
ld: framework not found UserNotifications
---
 pkgs/applications/terminal-emulators/wezterm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index 5b38354b1e97..0483f5b753a2 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -103,5 +103,7 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ SuperSandro2000 ];
     platforms = platforms.unix;
+    # Fails on missing UserNotifications framework while linking
+    broken = stdenv.isDarwin;
   };
 }
