From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/41] fix patchelf invocation
Date: Mon, 20 Jun 2022 12:26:10 +0000
Message-ID: <178320.patch.97a81b8d85a4@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/97a81b8d85a4c28e0ab02d5fe147db1e63083a50
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 60ca4430ec78..d6982af3f41c 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -243,7 +243,9 @@ in stdenv.mkDerivation {
 
     mkdir -p $out/lib
     cp -rL koreader-emulator-$(${stdenv.cc}/bin/cc -dumpmachine)/koreader $out/lib/koreader
-    ${patchelf}/bin/patchelf --shrink-rpath $out/lib/koreader/libs/*.so*
+    ${patchelf}/bin/patchelf --add-rpath $out/lib/koreader/libs/ $out/lib/koreader/libs/*.so*
+    ${patchelf}/bin/patchelf --allowed-rpath-prefixes /nix/store --shrink-rpath $out/lib/koreader/libs/*.so*
+
     runHook postInstall
     '';
 
