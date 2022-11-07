From: "Infinidoge" <infinidoge@doge-inc.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitter: patch source version/rev/url into about
Date: Mon, 07 Nov 2022 22:38:06 +0000
Message-ID: <200098.patch.3635e03479e5@nixpkgs.nixlore.dev>
In-Reply-To: <200098@nixpkgs.nixlore.dev>
References: <200098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200098/commits/3635e03479e5f182abec231d2a68a7a783a60e41
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nitter/default.nix          | 10 ++++++++++
 pkgs/servers/nitter/nitter-version.patch | 17 +++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/nitter/nitter-version.patch

diff --git a/pkgs/servers/nitter/default.nix b/pkgs/servers/nitter/default.nix
index 8005b78df53f..77edac169fb8 100644
--- a/pkgs/servers/nitter/default.nix
+++ b/pkgs/servers/nitter/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , nimPackages
 , nixosTests
+, substituteAll
 }:
 
 nimPackages.buildNimPackage rec {
@@ -15,6 +16,15 @@ nimPackages.buildNimPackage rec {
     hash = "sha256-fdzVfzmEFIej6Kb/K9MQyvbN8aN3hO7RetHL53cD59k=";
   };
 
+  patches = [
+    (substituteAll {
+      src = ./nitter-version.patch;
+      inherit version;
+      inherit (src) rev;
+      url = builtins.replaceStrings [ "archive" ".tar.gz" ] [ "commit" "" ] src.url;
+    })
+  ];
+
   buildInputs = with nimPackages; [
     flatty
     jester
diff --git a/pkgs/servers/nitter/nitter-version.patch b/pkgs/servers/nitter/nitter-version.patch
new file mode 100644
index 000000000000..94c78ad2d294
--- /dev/null
+++ b/pkgs/servers/nitter/nitter-version.patch
@@ -0,0 +1,17 @@
+diff --git a/src/views/about.nim b/src/views/about.nim
+index e7e8de9..54a6050 100644
+--- a/src/views/about.nim
++++ b/src/views/about.nim
+@@ -3,10 +3,8 @@ import os, strformat
+ import karax/[karaxdsl, vdom]
+ 
+ const
+-  date = staticExec("git show -s --format=\"%cd\" --date=format:\"%Y.%m.%d\"")
+-  hash = staticExec("git show -s --format=\"%h\"")
+-  link = "https://github.com/zedeus/nitter/commit/" & hash
+-  version = &"{date}-{hash}"
++  link = "@url@"
++  version = "@version@-@rev@"
+ 
+ var aboutHtml: string
+ 
