From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: fix build for darwin
Date: Wed, 06 Jul 2022 05:13:56 +0000
Message-ID: <180311.patch.b20edadac68b@nixpkgs.nixlore.dev>
In-Reply-To: <180311@nixpkgs.nixlore.dev>
References: <180311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180311/commits/b20edadac68b12acae9cd0bee89cffc82ac5db9e
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/wezterm/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index 4fed03db0dd0..ed264d55bf28 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -21,6 +21,7 @@
 , CoreGraphics
 , Cocoa
 , Foundation
+, darwin
 , libiconv
 , nixosTests
 , runCommand
@@ -71,6 +72,9 @@ rustPlatform.buildRustPackage rec {
     CoreGraphics
     Foundation
     libiconv
+  ] ++ lib.optionals (stdenv.isDarwin && (builtins.hasAttr "UserNotifications" darwin.apple_sdk.frameworks)) [
+    # added in macOS 11
+    darwin.apple_sdk.frameworks.UserNotifications
   ];
 
   postInstall = ''
@@ -118,8 +122,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://wezfurlong.org/wezterm";
     license = licenses.mit;
     maintainers = with maintainers; [ SuperSandro2000 ];
-    platforms = platforms.unix;
-    # Fails on missing UserNotifications framework while linking
-    broken = stdenv.isDarwin;
+    platforms = platforms.darwin ++ platforms.unix;
   };
 }
