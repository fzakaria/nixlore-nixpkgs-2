From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: minor code tweaks
Date: Fri, 30 Dec 2022 06:32:17 +0000
Message-ID: <208323.patch.fef9d11967bd@nixpkgs.nixlore.dev>
In-Reply-To: <208323@nixpkgs.nixlore.dev>
References: <208323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208323/commits/fef9d11967bd0cd9449d335fdd491a1d0a4b7dd5
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested by @zowoq in #207078.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/tools/misc/fzf/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index bf1884d311ee..16d9aab423aa 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -1,9 +1,9 @@
 { stdenv
 , lib
-, pkgs
 , buildGoModule
 , fetchFromGitHub
 , writeText
+, writeShellScriptBin
 , runtimeShell
 , installShellFiles
 , ncurses
@@ -16,8 +16,7 @@ let
   # so that using the shell completion (ctrl+r, etc) doesn't result in ugly
   # warnings on non-nixos machines
   ourPerl = if stdenv.isDarwin then perl else (
-    pkgs.writers.writeBashBin "perl" ''
-      #!${pkgs.runtimeShell}
+    writeShellScriptBin "perl" ''
       export LOCALE_ARCHIVE="${glibcLocales}/lib/locale/locale-archive"
       exec ${perl}/bin/perl "$@"
     '');
