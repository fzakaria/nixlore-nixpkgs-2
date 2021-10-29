From: "flexagoon" <flexagoon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 29 Oct 2021 16:33:50 +0000
Message-ID: <143696.patch.c8ea4705dd17@nixpkgs.nixlore.dev>
In-Reply-To: <143696@nixpkgs.nixlore.dev>
References: <143696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143696/commits/c8ea4705dd179000792b10b825caf03cd4be21b2
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../themes/kwin-decorations/sierra-breeze-enhanced/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
index 69820c1831f7..2f5230181d5e 100644
--- a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
+++ b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ kwin ];
 
   cmakeFlags = [
-    "-DCMAKE_INSTALL_PREFIX=/usr"
+    "-DCMAKE_INSTALL_PREFIX=$out"
     "-DCMAKE_BUILD_TYPE=Release"
     "-DBUILD_TESTING=OFF"
     "-DKDE_INSTALL_USE_QT_SYS_PATHS=ON"
@@ -31,7 +31,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "OSX-like window decoration for KDE Plasma written in C++";
     homepage = "https://github.com/kupiqu/SierraBreezeEnhanced";
-    downloadPage = "https://github.com/kupiqu/SierraBreezeEnhanced/releases";
     changelog = "https://github.com/kupiqu/SierraBreezeEnhanced/releases/tag/V${version}";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ flexagoon ];
