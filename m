From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 27 Jun 2021 02:42:29 +0000
Message-ID: <128270.patch.8049e17bcffe@nixpkgs.nixlore.dev>
In-Reply-To: <128270@nixpkgs.nixlore.dev>
References: <128270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128270/commits/8049e17bcffea736874f545f0100f530d6d38d31
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/0001-Use-FindLibobs.cmake.patch      | 13 -------------
 .../obs-studio/plugins/obs-move-transition.nix      |  1 -
 2 files changed, 14 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/0001-Use-FindLibobs.cmake.patch b/pkgs/applications/video/obs-studio/0001-Use-FindLibobs.cmake.patch
index 1aee8ba983ae..db7d5b4b31f4 100644
--- a/pkgs/applications/video/obs-studio/0001-Use-FindLibobs.cmake.patch
+++ b/pkgs/applications/video/obs-studio/0001-Use-FindLibobs.cmake.patch
@@ -1,12 +1,3 @@
-From 699c9df239d8a86c2ec07811d9df2e9e10b33665 Mon Sep 17 00:00:00 2001
-From: Tristan Gosselin-Hane <starcraft66@gmail.com>
-Date: Sat, 26 Jun 2021 22:26:02 -0400
-Subject: [PATCH] Use FindLibobs.cmake
-
----
- CMakeLists.txt | 19 ++++++++++++++++++-
- 1 file changed, 18 insertions(+), 1 deletion(-)
-
 diff --git a/CMakeLists.txt b/CMakeLists.txt
 index f6d8fa3..5f0657d 100644
 --- a/CMakeLists.txt
@@ -27,7 +18,6 @@ index f6d8fa3..5f0657d 100644
 +	"${LIBOBS_INCLUDE_DIR}/../UI/obs-frontend-api")
 +
  configure_file(${CMAKE_CURRENT_SOURCE_DIR}/version.h.in ${CMAKE_CURRENT_SOURCE_DIR}/version.h)
- 
  set(move-transition_HEADERS
 @@ -38,4 +49,10 @@ target_link_libraries(move-transition
  	libobs)
@@ -41,6 +31,3 @@ index f6d8fa3..5f0657d 100644
 +
 +install(DIRECTORY data/locale/
 +	DESTINATION "${CMAKE_INSTALL_PREFIX}/share/obs/obs-plugins/move-transition/locale")
--- 
-2.31.1
-
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
index e2223d4c787b..90a0a56971a2 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation rec {
   patches = [ ./0001-Use-FindLibobs.cmake.patch ];
 
   postPatch = ''
-    cat CMakeLists.txt
     substituteInPlace move-source-filter.c --replace '<../UI/obs-frontend-api/obs-frontend-api.h>' '<obs-frontend-api.h>'
     substituteInPlace move-value-filter.c --replace '<../UI/obs-frontend-api/obs-frontend-api.h>' '<obs-frontend-api.h>'
     substituteInPlace move-transition.c --replace '<../UI/obs-frontend-api/obs-frontend-api.h>' '<obs-frontend-api.h>'
