From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: fix failing test on 32-bit platforms
Date: Mon, 23 Jan 2023 09:42:42 +0000
Message-ID: <212234.patch.e7a14d6e1c80@nixpkgs.nixlore.dev>
In-Reply-To: <212234@nixpkgs.nixlore.dev>
References: <212234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212234/commits/e7a14d6e1c80e4c1f5a227a15ddb795c1e3f5a7c
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fzf/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index 6a29151a5178..8e84b5d6fc7c 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -2,6 +2,7 @@
 , lib
 , buildGoModule
 , fetchFromGitHub
+, fetchpatch
 , writeText
 , writeShellScriptBin
 , runtimeShell
@@ -46,6 +47,16 @@ buildGoModule rec {
     "-s" "-w" "-X main.version=${version} -X main.revision=${src.rev}"
   ];
 
+  patches = [
+    # fix for test failure on 32-bit platforms
+    # can be removed in the next release of fzf
+    # https://github.com/junegunn/fzf/issues/3127
+    (fetchpatch {
+      url = "https://github.com/junegunn/fzf/commit/aa7361337d3f78ae1e32283ba395446025323abb.patch";
+      hash = "sha256-ZmBdJa7eq9f58f2pL7QrtDSApkQJQBH/Em12J5xk3Q4=";
+    })
+  ];
+
   # The vim plugin expects a relative path to the binary; patch it to abspath.
   postPatch = ''
     sed -i -e "s|expand('<sfile>:h:h')|'$out'|" plugin/fzf.vim
