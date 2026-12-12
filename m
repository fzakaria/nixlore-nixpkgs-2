From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mame: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:44:44 +0000
Message-ID: <601499.patch.fd35ce56818e@nixpkgs.nixlore.dev>
In-Reply-To: <601499@nixpkgs.nixlore.dev>
References: <601499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601499/commits/fd35ce56818efab47801fe82ea6b4c662307388f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mame/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/mame/package.nix b/pkgs/by-name/ma/mame/package.nix
index bffc46c95d8d..8e2ff26f564d 100644
--- a/pkgs/by-name/ma/mame/package.nix
+++ b/pkgs/by-name/ma/mame/package.nix
@@ -71,6 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     "USE_SYSTEM_LIB_UTF8PROC=1"
     "USE_SYSTEM_LIB_SQLITE3=1"
     "USE_SYSTEM_LIB_ZLIB=1"
+    # Qt debugger runs qmake6 from PATH otherwise
+    "QT_HOME=${qt6.qtbase}"
   ];
 
   # https://docs.mamedev.org/initialsetup/compilingmame.html
@@ -101,6 +103,9 @@ stdenv.mkDerivation (finalAttrs: {
     libpcap
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     copyDesktopItems
     installShellFiles
