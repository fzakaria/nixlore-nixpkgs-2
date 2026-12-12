From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lc3tools: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:05:59 +0000
Message-ID: <601513.patch.ca7032aa920d@nixpkgs.nixlore.dev>
In-Reply-To: <601513@nixpkgs.nixlore.dev>
References: <601513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601513/commits/ca7032aa920d978b514f46bfa8bbc88980e34e16
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lc3tools/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lc/lc3tools/package.nix b/pkgs/by-name/lc/lc3tools/package.nix
index 461a85ea2aea..1d1f40a9c885 100644
--- a/pkgs/by-name/lc/lc3tools/package.nix
+++ b/pkgs/by-name/lc/lc3tools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   unzip,
   flex,
   tk,
@@ -33,13 +34,27 @@ stdenv.mkDerivation {
     ./0004-configure-use-cc.patch
   ];
 
-  nativeBuildInputs = [ unzip ];
-  buildInputs = [
+  postPatch = ''
+    # Host wish for lc3sim-tk, which configure would look up in PATH
+    substituteInPlace configure \
+      --replace-fail ":wish:" ":" \
+      --replace-fail '$wish' '${lib.getExe' tk "wish"}'
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
     flex
+    unzip
+  ];
+  buildInputs = [
     tk
     ncurses
     readline
-  ];
+  ]
+  # Shebang of lc3sim-tk
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
 
   env = {
     # lumetta published this a while ago but handrolled his configure
