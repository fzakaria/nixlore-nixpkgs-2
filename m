From: "qubitnano" <shane.longshore@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fix missing bin/common-tests
Date: Mon, 02 Oct 2023 03:54:41 +0000
Message-ID: <258516.patch.0d8a7ce67b52@nixpkgs.nixlore.dev>
In-Reply-To: <258516@nixpkgs.nixlore.dev>
References: <258516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258516/commits/0d8a7ce67b520227e230602e1f9eddb883f9983a
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/duckstation/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
index e61d072dd62b..3a1b4a6374d8 100644
--- a/pkgs/applications/emulators/duckstation/default.nix
+++ b/pkgs/applications/emulators/duckstation/default.nix
@@ -62,9 +62,15 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     "-DUSE_DRMKMS=ON"
+    "-DBUILD_TESTS=ON"
   ]
   ++ lib.optionals enableWayland [ "-DUSE_WAYLAND=ON" ];
 
+  postPatch = ''
+      substituteInPlace src/CMakeLists.txt \
+      --replace 'add_subdirectory(common-tests EXCLUDE_FROM_ALL)' 'add_subdirectory(common-tests)'
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "duckstation-qt";
@@ -92,8 +98,7 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  #common-tests not found as of 2023-09-30
-  doCheck = false;
+  doCheck = true;
   checkPhase = ''
     runHook preCheck
     bin/common-tests
