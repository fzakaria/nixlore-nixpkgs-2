From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: 0.17.1.1 -> 0.17.1.3
Date: Mon, 09 Nov 2020 22:08:47 +0000
Message-ID: <103208.c724307405@nixpkgs.nixlore.dev>
In-Reply-To: <103208@nixpkgs.nixlore.dev>
References: <103208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103208#issuecomment-724307405
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a better solution, but hopefully it will be fixed in the next release:
```
From b64f79a629fea0cffaf23609ec71d1460f90c2d6 Mon Sep 17 00:00:00 2001
From: rnhmjoj <rnhmjoj@inventati.org>
Date: Mon, 9 Nov 2020 23:01:21 +0100
Subject: [PATCH] monero-gui: fix build

---
 pkgs/applications/blockchains/monero-gui/default.nix   |  2 +-
 .../blockchains/monero-gui/duplicate-includes.patch    | 10 ++++++++++
 2 files changed, 11 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/blockchains/monero-gui/duplicate-includes.patch

diff --git a/pkgs/applications/blockchains/monero-gui/default.nix b/pkgs/applications/blockchains/monero-gui/default.nix
index bd6aacc9a94..72936f1765f 100644
--- a/pkgs/applications/blockchains/monero-gui/default.nix
+++ b/pkgs/applications/blockchains/monero-gui/default.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     chmod -R +w source/monero
   '';
 
-  patches = [ ./move-log-file.patch ];
+  patches = [ ./move-log-file.patch ./duplicate-includes.patch ];
 
   postPatch = ''
     # set monero-gui version
diff --git a/pkgs/applications/blockchains/monero-gui/duplicate-includes.patch b/pkgs/applications/blockchains/monero-gui/duplicate-includes.patch
new file mode 100644
index 00000000000..de045e36731
--- /dev/null
+++ b/pkgs/applications/blockchains/monero-gui/duplicate-includes.patch
@@ -0,0 +1,10 @@
+--- a/CMakeLists.txt	2020-11-09 22:38:42.948315032 +0100
++++ b/CMakeLists.txt	2020-11-09 22:56:07.411646638 +0100
+@@ -231,7 +231,6 @@
+   endif()
+ 
+   if(CMAKE_PREFIX_PATH)
+-    include_directories(${CMAKE_PREFIX_PATH}/include)
+     set(CMAKE_BUILD_RPATH "${CMAKE_PREFIX_PATH}/lib")
+   endif()
+ endif()
-- 
2.28.0


```
