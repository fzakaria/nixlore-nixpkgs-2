From: "Quag" <quaggy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove pkgs/development/libraries/libnut/prefix.patch and remove dontConfigure = true
Date: Sun, 02 Oct 2022 17:33:36 +0000
Message-ID: <194104.patch.e01226be9ebb@nixpkgs.nixlore.dev>
In-Reply-To: <194104@nixpkgs.nixlore.dev>
References: <194104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194104/commits/e01226be9ebbba24206abcd0674f460b20c4f55e
X-GitHub-Login: quag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnut/default.nix  |  6 ++----
 pkgs/development/libraries/libnut/prefix.patch | 10 ----------
 2 files changed, 2 insertions(+), 14 deletions(-)
 delete mode 100644 pkgs/development/libraries/libnut/prefix.patch

diff --git a/pkgs/development/libraries/libnut/default.nix b/pkgs/development/libraries/libnut/default.nix
index aa4641be780f..401327b0158a 100644
--- a/pkgs/development/libraries/libnut/default.nix
+++ b/pkgs/development/libraries/libnut/default.nix
@@ -13,9 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   sourceRoot = "${src.name}/src/trunk";
-  patches = [ ./prefix.patch ];
-  dontConfigure = true;
-  makeFlags = [ "prefix=$(out)" ];
+  makeFlags = ["prefix=$(out)"];
   installTargets = [
     "install-libnut"
     "install-nututils"
@@ -25,7 +23,7 @@ stdenv.mkDerivation rec {
     description = "A library to read/write the NUT video container format";
     homepage = "https://git.ffmpeg.org/gitweb/nut.git";
     license = licenses.mit;
-    maintainers = with maintainers; [ quag ];
+    maintainers = with maintainers; [quag];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/development/libraries/libnut/prefix.patch b/pkgs/development/libraries/libnut/prefix.patch
deleted file mode 100644
index f114e0b51a92..000000000000
--- a/pkgs/development/libraries/libnut/prefix.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/config.mak b/config.mak
-index 7d88c34..65aa7b1 100644
---- a/config.mak
-+++ b/config.mak
-@@ -1,5 +1,3 @@
--PREFIX = /usr/local
--prefix = $(DESTDIR)$(PREFIX)
- 
- #CFLAGS += -DDEBUG
- 
