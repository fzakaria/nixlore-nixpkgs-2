From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fluffychat: 1.2.0 -> 1.8.0
Date: Thu, 12 Jan 2023 01:43:26 +0000
Message-ID: <210287.patch.9553b8ddf4e1@nixpkgs.nixlore.dev>
In-Reply-To: <210287@nixpkgs.nixlore.dev>
References: <210287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210287/commits/9553b8ddf4e1e9af09d677957c3642a7b724cfd2
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/fluffychat/default.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
index e9eb0c94375d..acae663007cb 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -1,22 +1,28 @@
 { lib
+, stdenv
 , fetchFromGitLab
-, flutter2
+, flutter
+, mesa
 , olm
+, fribidi
 , imagemagick
 , makeDesktopItem
 }:
 
-flutter2.mkFlutterApp rec {
+flutter.mkFlutterApp rec {
   pname = "fluffychat";
-  version = "1.2.0";
+  version = "1.8.0";
 
-  vendorHash = "sha256-1PDX023WXRmRe/b1L+6Du91BvGwYNp3YATqYSQdPrRY=";
+  vendorHash = {
+    "x86_64-linux" = "sha256-MnqgBCrTgq46AavzZ53G7Wmw/5yCgQlxOSpzPnphUUk=";
+    "aarch64-linux" = "sha256-SRRVw98Pqa9GBpnSv/8oKad5nUGB+UCSvW3isuVhfuA=";
+  }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
 
   src = fetchFromGitLab {
     owner = "famedly";
     repo = "fluffychat";
     rev = "v${version}";
-    hash = "sha256-PJH3jMQc6u9R6Snn+9rNN8t+8kt6l3Xt7zKPbpqj13E=";
+    hash = "sha256-i3kG4dXGzeOsQM+ZDI3ENrV7NyXpJOC8M+pS77lwwac=";
   };
 
   desktopItem = makeDesktopItem {
@@ -29,6 +35,7 @@ flutter2.mkFlutterApp rec {
   };
 
   buildInputs = [
+    mesa
     olm
   ];
 
@@ -36,6 +43,8 @@ flutter2.mkFlutterApp rec {
     imagemagick
   ];
 
+  NIX_CFLAGS_COMPILE = "-I${fribidi}/include/fribidi";
+
   flutterExtraFetchCommands = ''
     M=$(echo $TMP/.pub-cache/hosted/pub.dartlang.org/matrix-*)
     sed -i $M/scripts/prepare.sh \
