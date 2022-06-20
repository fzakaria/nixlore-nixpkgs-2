From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/41] sdcv uses a different download mechanism, so we need a different approach
Date: Mon, 20 Jun 2022 12:25:57 +0000
Message-ID: <178320.patch.fd25714befec@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/fd25714befeca4a2a6d8cfd5d459dbf60f3d9ca0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix         |  6 ++++--
 .../misc/koreader/patches/redirect-sdcv.patch       | 13 +++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/misc/koreader/patches/redirect-sdcv.patch

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 3acbc7ee1764..d1910aa0aae2 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -126,8 +126,10 @@ in stdenv.mkDerivation {
     # can't seem to get the build process to use the one from nixpkgs.
     ./patches/omit-lua-spore.patch
 
-    # had to disable sdcv; will re-enable soon
-    ./patches/disable-sdcv.patch
+    # unlike all the other vendored projects, sdcv is downloaded using
+    # download_project rather than ko_write_gitclone_script, so it
+    # requires a different approach.
+    ./patches/redirect-sdcv.patch
   ];
 
   postPatch =
diff --git a/pkgs/applications/misc/koreader/patches/redirect-sdcv.patch b/pkgs/applications/misc/koreader/patches/redirect-sdcv.patch
new file mode 100644
index 000000000000..9451e80074c8
--- /dev/null
+++ b/pkgs/applications/misc/koreader/patches/redirect-sdcv.patch
@@ -0,0 +1,13 @@
+diff --git a/thirdparty/sdcv/CMakeLists.txt b/thirdparty/sdcv/CMakeLists.txt
+index b0fc5cc9..db7a293e 100644
+--- a/base/thirdparty/sdcv/CMakeLists.txt
++++ b/base/thirdparty/sdcv/CMakeLists.txt
+@@ -90,7 +90,7 @@ ko_write_gitclone_script(
+ download_project(
+     PROJ ${PROJECT_NAME}
+     GIT_REPOSITORY
+-    https://github.com/Dushistov/sdcv.git
++    ${CMAKE_BINARY_DIR}/../git_checkout/sdcv
+     GIT_TAG
+     ${SDCV_GIT_COMMIT}
+     #DOWNLOAD_COMMAND ${CMAKE_COMMAND} -P ${GIT_CLONE_SCRIPT_FILENAME}
