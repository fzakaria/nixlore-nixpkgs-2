From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] treewide: add pagerCommand passthru
Date: Tue, 20 Oct 2020 08:07:39 +0000
Message-ID: <101127.patch.b7a8df78eb8e@nixpkgs.nixlore.dev>
In-Reply-To: <101127@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127/commits/b7a8df78eb8ed368aa6516b5bf6b03a21686560d
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new passthru to all pager derivations, containing a string
suitable to be used as the $PAGER environment variable.
---
 pkgs/os-specific/linux/busybox/default.nix    | 5 ++++-
 pkgs/os-specific/linux/util-linux/default.nix | 2 ++
 pkgs/tools/misc/less/default.nix              | 2 ++
 pkgs/tools/misc/most/default.nix              | 2 ++
 pkgs/tools/misc/page/default.nix              | 2 ++
 pkgs/tools/misc/vimpager/build.nix            | 2 ++
 6 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 99aa12103ab1..9891c9083b34 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -142,5 +142,8 @@ stdenv.mkDerivation rec {
     priority = 10;
   };
 
-  passthru.editorCommand = "vi";
+  passthru = {
+    editorCommand = "vi";
+    pagerCommand = "less";
+  };
 }
diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
index ac6ad8a4bb76..cef257d09e94 100644
--- a/pkgs/os-specific/linux/util-linux/default.nix
+++ b/pkgs/os-specific/linux/util-linux/default.nix
@@ -70,4 +70,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     priority = 6; # lower priority than coreutils ("kill") and shadow ("login" etc.) packages
   };
+
+  passthru.pagerCommand = "more";
 }
diff --git a/pkgs/tools/misc/less/default.nix b/pkgs/tools/misc/less/default.nix
index 9b1aa0dc5906..8db30de04568 100644
--- a/pkgs/tools/misc/less/default.nix
+++ b/pkgs/tools/misc/less/default.nix
@@ -21,4 +21,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ eelco dtzWill ];
   };
+
+  passthru.pagerCommand = "less";
 }
diff --git a/pkgs/tools/misc/most/default.nix b/pkgs/tools/misc/most/default.nix
index 7adac5ee2ee6..1c89040fb682 100644
--- a/pkgs/tools/misc/most/default.nix
+++ b/pkgs/tools/misc/most/default.nix
@@ -37,4 +37,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     platforms = platforms.unix;
   };
+
+  passthru.pagerCommand = "most";
 }
diff --git a/pkgs/tools/misc/page/default.nix b/pkgs/tools/misc/page/default.nix
index c93084a16d7e..27468ada477a 100644
--- a/pkgs/tools/misc/page/default.nix
+++ b/pkgs/tools/misc/page/default.nix
@@ -28,4 +28,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mit;
     maintainers = [ maintainers.s1341 ];
   };
+
+  passthru.pagerCommand = "page";
 }
diff --git a/pkgs/tools/misc/vimpager/build.nix b/pkgs/tools/misc/vimpager/build.nix
index 60389f6862b6..9d60296dc363 100644
--- a/pkgs/tools/misc/vimpager/build.nix
+++ b/pkgs/tools/misc/vimpager/build.nix
@@ -36,4 +36,6 @@ stdenv.mkDerivation {
     license     = with licenses; [ bsd2 mit vim ];
     platforms   = platforms.unix;
   };
+
+  passthru.pagerCommand = "vimpager";
 }
