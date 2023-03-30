From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitter-color-emoji: 14.0.2 -> 14.1.2
Date: Thu, 30 Mar 2023 00:48:24 +0000
Message-ID: <223824.patch.4c135f04bd29@nixpkgs.nixlore.dev>
In-Reply-To: <223824@nixpkgs.nixlore.dev>
References: <223824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223824/commits/4c135f04bd291a79a8ed4c8fc25c1b9a76df0e63
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update switches to @jdecked's fork, which is now used by Discord.

Elon Musk fired the employees who maintained Twemoji; @jdecked is one
of the two former employees who maintained it, so it seems likely this
could become the new upstream of its development.

https://github.com/jdecked/twemoji/issues/10#issuecomment-1487768059
---
 pkgs/data/fonts/twitter-color-emoji/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/twitter-color-emoji/default.nix b/pkgs/data/fonts/twitter-color-emoji/default.nix
index a01b02bdfaf0..4a9e8171afa4 100644
--- a/pkgs/data/fonts/twitter-color-emoji/default.nix
+++ b/pkgs/data/fonts/twitter-color-emoji/default.nix
@@ -14,14 +14,14 @@
 }:
 
 let
-  version = "14.0.0";
+  version = "14.1.2";
 
   twemojiSrc = fetchFromGitHub {
     name = "twemoji";
-    owner = "twitter";
+    owner = "jdecked";
     repo = "twemoji";
     rev = "v${version}";
-    sha256 = "sha256-ar6rBYudMIMngMVe/IowDV3X8wA77JBA6g0x/M7YLMg=";
+    sha256 = "sha256-UQ4PwO4D1kw7JOMf6xSaRBfT822KwrvWBPDmaQjkRVQ=";
   };
 
   pythonEnv =
@@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
 
       This font uses Google’s CBDT format making it work on Android and Linux graphical stack.
     '';
-    homepage = "https://twemoji.twitter.com/";
+    homepage = "https://github.com/jdecked/twemoji";
     # In noto-emoji-fonts source
     ## noto-emoji code is in ASL 2.0 license
     ## Emoji fonts are under OFL license
