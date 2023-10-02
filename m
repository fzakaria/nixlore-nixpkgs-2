From: "qubitnano" <shane.longshore@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] USE_DRMKMS was removed. USE_WAYLAND renamed to ENABLE_WAYLAND, but this appears to be default in duckstation cmake anyway.
Date: Mon, 02 Oct 2023 03:54:43 +0000
Message-ID: <258516.patch.c71902911167@nixpkgs.nixlore.dev>
In-Reply-To: <258516@nixpkgs.nixlore.dev>
References: <258516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258516/commits/c71902911167dfe4b36c47223b12c7e372310d27
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/duckstation/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
index f1908b4a9ec4..319edd9cbdf5 100644
--- a/pkgs/applications/emulators/duckstation/default.nix
+++ b/pkgs/applications/emulators/duckstation/default.nix
@@ -64,10 +64,9 @@ stdenv.mkDerivation {
   ++ cubeb.passthru.backendLibs;
 
   cmakeFlags = [
-    "-DUSE_DRMKMS=ON"
     "-DBUILD_TESTS=ON"
   ]
-  ++ lib.optionals enableWayland [ "-DUSE_WAYLAND=ON" ];
+  ++ lib.optionals enableWayland [ "-DENABLE_WAYLAND=ON" ];
 
   postPatch = ''
       substituteInPlace src/CMakeLists.txt \
