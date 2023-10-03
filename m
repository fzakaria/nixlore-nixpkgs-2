From: "nixpkgs-upkeep-bot" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.82.2 -> 1.82.3
Date: Tue, 03 Oct 2023 00:29:28 +0000
Message-ID: <258693.patch.f8c46763db5f@nixpkgs.nixlore.dev>
In-Reply-To: <258693@nixpkgs.nixlore.dev>
References: <258693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258693/commits/f8c46763db5fd984d7ee5dd263fd5a1f87109ae5
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 884aca67823b..704961d4962a 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -30,21 +30,21 @@ let
   archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "0i6zk4zkwcw5lnzhg7vvnsw17nar97bbq3iishag9cpjqs9jpq4z";
-    x86_64-darwin = "1sy0ir4mhw9j5ifiv6d2928gcs8wfksxlsp312r9nsmc2h0i11g6";
-    aarch64-linux = "13lsycmia9yj6s7zf441vg8c0pipxpxdrnrj7v4rhjlvixjb8f8k";
-    aarch64-darwin = "1qwmwx0q05lzhsb8810kjk1lcw4wm7cr0zn7pkyjlsda0vkcc5g8";
-    armv7l-linux = "1hlnd9w141phrd3mzkhgiskbcnxqb05396frrv38pns007xhj103";
+    x86_64-linux = "0dj3zq1h096kinjigyc9lzj2ya5j8sy81ihri38gf9q90h4l4ki1";
+    x86_64-darwin = "1kg56kgsn41ngjhqxy43zkdqd2fmlhk13g3lim3kaz028gplfpjl";
+    aarch64-linux = "0m28i8wmm9k94i2sjngqdir5nzr9xn403isx3wi9jcgpj2ys2wkv";
+    aarch64-darwin = "0zfv5i2pnihgghqj5chd4yhmfskd5cnjmmhsm6z6ksxqwjijr999";
+    armv7l-linux = "1n0v4q40px5vn7x283rfwrla9c39mfizhy3myfl9pl3145v8jd6b";
   }.${system} or throwSystem;
 in
   callPackage ./generic.nix rec {
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.82.2";
+    version = "1.82.3";
     pname = "vscode" + lib.optionalString isInsiders "-insiders";
 
     # This is used for VS Code - Remote SSH test
-    rev = "abd2f3db4bdb28f9e95536dfa84d8479f1eb312d";
+    rev = "fdb98833154679dbaa7af67a5a29fe19e55c2b73";
 
     executableName = "code" + lib.optionalString isInsiders "-insiders";
     longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
@@ -68,7 +68,7 @@ in
       src = fetchurl {
         name = "vscode-server-${rev}.tar.gz";
         url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-        sha256 = "1d1ypmasr7zj4csinb5nj531ckj7a1pgn36469fdzwn0xjrgkg16";
+        sha256 = "084vjlc0mixz6z0mrpi5qxx8drn7mks89g7gqrgb4q529bxk0rgf";
       };
     };
 
