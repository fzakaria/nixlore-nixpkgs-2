From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack: Return a dummy derivation on unsupported platforms
Date: Sat, 23 May 2020 23:02:25 +0000
Message-ID: <88727.patch.ea02f3bd9e7f@nixpkgs.nixlore.dev>
In-Reply-To: <88727@nixpkgs.nixlore.dev>
References: <88727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88727/commits/ea02f3bd9e7fd99504df9896ee3a79b4e9abe2a6
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `--show-trace` the Slack derivation throws an error where it's
not clear which package throws the error.

Returning a dummy derivation with platforms set to `[]` results in a
friendlier error message with a lot more context.
---
 .../instant-messengers/slack/default.nix      | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
index 9cf436ff18f3..bc4ff6188193 100644
--- a/pkgs/applications/networking/instant-messengers/slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/slack/default.nix
@@ -29,6 +29,7 @@
 , systemd
 , xdg_utils
 , xorg
+, runCommand
 }:
 
 let
@@ -161,6 +162,18 @@ let
       defaults write com.tinyspeck.slackmacgap SlackNoAutoUpdates -bool YES
     '';
   };
-in if stdenv.isDarwin
-  then darwin
-  else linux
+
+  # Fallback to dummy derivation to give the user a better error message
+  dummyDerivation = runCommand pname {
+    name = pname;
+    inherit pname version meta;
+    platforms = [];
+  } ''
+    >&2 echo "There is no Slack derivation for system ${system}"
+    exit 1
+  '';
+
+in {
+  x86_64-darwin = darwin;
+  x86_64-linux = linux;
+}.${system} or dummyDerivation
