From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvterm-neovim: 0.1.3 -> 0.3
Date: Fri, 30 Sep 2022 09:40:31 +0000
Message-ID: <193677.patch.963a660fd51b@nixpkgs.nixlore.dev>
In-Reply-To: <193677@nixpkgs.nixlore.dev>
References: <193677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193677/commits/963a660fd51beacab245cad8eb022f37caac5e23
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changed the url to upstream, neovim stopped using its own fork of libvterm https://github.com/neovim/neovim/wiki/Deps#forks
---
 .../libraries/libvterm-neovim/default.nix        | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/libvterm-neovim/default.nix b/pkgs/development/libraries/libvterm-neovim/default.nix
index ec6e489f2845..cee66dd9d08e 100644
--- a/pkgs/development/libraries/libvterm-neovim/default.nix
+++ b/pkgs/development/libraries/libvterm-neovim/default.nix
@@ -5,16 +5,12 @@
 , libtool
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (drv: {
   pname = "libvterm-neovim";
-  # Releases are not tagged, look at commit history to find latest release
-  version = "0.1.3";
-
-  src = fetchFromGitHub {
-    owner = "neovim";
-    repo = "libvterm";
-    rev = "65dbda3ed214f036ee799d18b2e693a833a0e591";
-    sha256 = "0r6yimzbkgrsi9aaxwvxahai2lzgjd1ysblr6m6by5w459853q3n";
+  version = "0.3";
+  src = builtins.fetchTarball {
+    url = "https://www.leonerd.org.uk/code/libvterm/libvterm-${drv.version}.tar.gz";
+    sha256 = "0zg6sn5brwrnqaab883pdj0l2swk5askbbwbdam0zq55ikbrzgar";
   };
 
   nativeBuildInputs = [ perl libtool ];
@@ -31,4 +27,4 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ rvolosatovs ];
     platforms = platforms.unix;
   };
-}
+})
