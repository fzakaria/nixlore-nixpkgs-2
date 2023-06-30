From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-desktop: unset QT_SCREEN_SCALE_FACTORS and QT_SCALE_FACTOR in wrapper
Date: Fri, 30 Jun 2023 01:05:02 +0000
Message-ID: <240623.patch.72791eb73267@nixpkgs.nixlore.dev>
In-Reply-To: <240623@nixpkgs.nixlore.dev>
References: <240623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240623/commits/72791eb732677d12b307837926f03f6f44e5d025
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/239814
Icons in Telegram Desktop pixelated when using display scaling in KDE
---
 .../telegram/telegram-desktop/default.nix                   | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 4de6ce1bce4c..e24318814db1 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -190,7 +190,11 @@ stdenv.mkDerivation rec {
       "''${gappsWrapperArgs[@]}" \
       "''${qtWrapperArgs[@]}" \
       --prefix LD_LIBRARY_PATH : "${xorg.libXcursor}/lib" \
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+      `# workaround for https://bugs.kde.org/show_bug.cgi?id=471443` \
+      `# Low-res Images in Qt Apps when using fractional scaling` \
+      --unset  QT_SCREEN_SCALE_FACTORS \
+      --unset  QT_SCALE_FACTOR
   '';
 
   passthru = {
