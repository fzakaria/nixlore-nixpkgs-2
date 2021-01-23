From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3{9,10}: add tzdata to config
Date: Sat, 23 Jan 2021 20:19:30 +0000
Message-ID: <110622.patch.1ecb31bad2ad@nixpkgs.nixlore.dev>
In-Reply-To: <110622@nixpkgs.nixlore.dev>
References: <110622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110622/commits/1ecb31bad2addd73660dab134c4e7e649249512b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 4 ++++
 pkgs/development/interpreters/python/default.nix         | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 347245f8a01b..627eec9c6272 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -8,6 +8,7 @@
 , openssl
 , readline
 , sqlite
+, tzdata
 , tcl ? null, tk ? null, tix ? null, libX11 ? null, xorgproto ? null, x11Support ? false
 , bluez ? null, bluezSupport ? false
 , zlib
@@ -246,6 +247,9 @@ in with passthru; stdenv.mkDerivation {
     "--without-ensurepip"
     "--with-system-expat"
     "--with-system-ffi"
+  ] ++ optionals (tzdata != null && pythonAtLeast "3.9" ) [
+    # https://docs.python.org/3/library/zoneinfo.html#zoneinfo-data-compile-time-config
+    "--with-tzpath=${tzdata}/share/zoneinfo"
   ] ++ optionals enableOptimizations [
     "--enable-optimizations"
   ] ++ optionals (pythonOlder "3.7") [
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 1133ad2009a2..81d05498157b 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -197,6 +197,7 @@ in {
     ncurses = null;
     gdbm = null;
     sqlite = null;
+    tzdata = null;
     configd = null;
     stripConfig = true;
     stripIdlelib = true;
