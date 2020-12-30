From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] stdenv/native: give /usr/local precedence over /usr and /
Date: Wed, 30 Dec 2020 21:38:12 +0000
Message-ID: <107995.patch.8cd3a7dcca62@nixpkgs.nixlore.dev>
In-Reply-To: <107995@nixpkgs.nixlore.dev>
References: <107995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107995/commits/8cd3a7dcca62f8304ce8b7193ca962150f65ca6f
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/usr/local is usually going to be newer & more compatible with the
system than /usr & /. For instance, macOS / Darwin comes with
/bin/chmod which doesn’t understand ‘--’ flags. So, give /usr/local
precedence so that the user can install the GNU versions of these
utils themselves.
---
 pkgs/stdenv/native/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index e7d9d8c2fdc9..b7c2d274357f 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -17,7 +17,7 @@ let
     (if system == "i686-solaris" then [ "/usr/gnu" ] else []) ++
     (if system == "i686-netbsd" then [ "/usr/pkg" ] else []) ++
     (if system == "x86_64-solaris" then [ "/opt/local/gnu" ] else []) ++
-    ["/" "/usr" "/usr/local"];
+    [ "/usr/local"  "/usr" "/" ];
 
   prehookBase = ''
     # Disable purity tests; it's allowed (even needed) to link to
