From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-desktop: patch for failing to open links on wayland
Date: Thu, 08 Jun 2023 08:59:12 +0000
Message-ID: <236615.patch.fee71b7f5970@nixpkgs.nixlore.dev>
In-Reply-To: <236615@nixpkgs.nixlore.dev>
References: <236615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236615/commits/fee71b7f5970f5c46b18ac8f0beffb8bb400c26c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/telegram-desktop/default.nix                | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 3fa19c21ba7f..7f1d7f30a4a5 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -94,6 +94,15 @@ stdenv.mkDerivation rec {
       url = "https://salsa.debian.org/debian/telegram-desktop/-/raw/09b363ed5a4fcd8ecc3282b9bfede5fbb83f97ef/debian/patches/Disable-register-custom-scheme.patch";
       hash = "sha256-B8X5lnSpwwdp1HlvyXJWQPybEN+plOwimdV5gW6aY2Y=";
     })
+    # Bring custom xdg-activation implementation back
+    # Fixes https://github.com/telegramdesktop/tdesktop/issues/2635: TG desktop doen't open links
+    # https://github.com/desktop-app/lib_base/pull/180
+    (fetchpatch {
+      url = "https://github.com/desktop-app/lib_base/commit/6041498fbafcd0a22df88b7973d9e8f9bdf16958.patch";
+      extraPrefix = "Telegram/lib_base/";
+      stripLen = 1;
+      hash = "sha256-9IV1T/tjN2VA7wcpbt2GRpOMC76yOzRlGWuIAa8HTX0=";
+    })
   ];
 
   postPatch = ''
