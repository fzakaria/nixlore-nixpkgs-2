From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: 0.35.1 -> 0.36.0
Date: Mon, 16 Jan 2023 20:45:40 +0000
Message-ID: <211144.patch.b22759ce38a8@nixpkgs.nixlore.dev>
In-Reply-To: <211144@nixpkgs.nixlore.dev>
References: <211144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211144/commits/b22759ce38a87cf891b11e1fc5131b2e9c3e986e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/junegunn/fzf/compare/0.35.1...0.36.0

Changelog: https://github.com/junegunn/fzf/blob/0.36.0/CHANGELOG.md
---
 pkgs/tools/misc/fzf/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index 16d9aab423aa..7f909b490daa 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -9,6 +9,8 @@
 , ncurses
 , perl
 , glibcLocales
+, testers
+, fzf
 }:
 
 let
@@ -23,16 +25,16 @@ let
 in
 buildGoModule rec {
   pname = "fzf";
-  version = "0.35.1";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "junegunn";
     repo = pname;
     rev = version;
-    sha256 = "sha256-Zn//z66apkhUd2RvLZSV8PqmocQdVmPngfyK4jmWsfs=";
+    hash = "sha256-1PKu8l4Mx17CpePUE0JEnLPNsUdJ0KvW6Lx6VZM27kI=";
   };
 
-  vendorSha256 = "sha256-EjcOcrADHdwTCGimv2BRvbjqSZxz4isWhGmPbWQ7YDE=";
+  vendorHash = "sha256-MsMwBBualAwJzCrv/WNBJakv6LcKZYsDUqkNmivUMOQ=";
 
   outputs = [ "out" "man" ];
 
@@ -81,6 +83,10 @@ buildGoModule rec {
     chmod +x $out/bin/fzf-share
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = fzf;
+  };
+
   meta = with lib; {
     homepage = "https://github.com/junegunn/fzf";
     description = "A command-line fuzzy finder written in Go";
