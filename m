From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy27: unbreak on aarch64-darwin
Date: Sun, 08 Jan 2023 14:34:07 +0000
Message-ID: <209699.patch.9d10b68a8562@nixpkgs.nixlore.dev>
In-Reply-To: <209699@nixpkgs.nixlore.dev>
References: <209699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209699/commits/9d10b68a8562e154141a56e228e8f6ac55c2bf29
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/pypy/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 801099dd44b3..e9c2e3d1aa0e 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -158,6 +158,11 @@ in with passthru; stdenv.mkDerivation rec {
     ${lib.optionalString stdenv.isDarwin ''
       install_name_tool -change @rpath/lib${executable}-c.dylib $out/lib/lib${executable}-c.dylib $out/bin/${executable}
     ''}
+    ${lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
+      mkdir -p $out/${executable}-c/pypy/bin
+      mv $out/bin/${executable} $out/${executable}-c/pypy/bin/${executable}
+      ln -s $out/${executable}-c/pypy/bin/${executable} $out/bin/${executable}
+    ''}
 
     # verify cffi modules
     $out/bin/${executable} -c ${if isPy3k then "'import tkinter;import sqlite3;import curses;import lzma'" else "'import Tkinter;import sqlite3;import curses'"}
@@ -174,7 +179,6 @@ in with passthru; stdenv.mkDerivation rec {
     description = "Fast, compliant alternative implementation of the Python language (${pythonVersion})";
     license = licenses.mit;
     platforms = [ "aarch64-linux" "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
-    broken = stdenv.isDarwin && stdenv.isAarch64;
     maintainers = with maintainers; [ andersk ];
   };
 }
