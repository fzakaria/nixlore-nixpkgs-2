From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmt: fix cmake include path
Date: Sat, 23 May 2020 22:32:59 +0000
Message-ID: <88723.patch.00dff9a99e39@nixpkgs.nixlore.dev>
In-Reply-To: <88723@nixpkgs.nixlore.dev>
References: <88723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88723/commits/00dff9a99e39e2678a5f97222130d84d8b010242
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change the include path in fmt cmake in order to point to the dev
derivation instead of the out derivation.
---
 pkgs/development/libraries/fmt/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 4741a3d156a5..97d98e018ab5 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -30,6 +30,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  # fix paths in cmake
+  postInstall = ''
+    substituteInPlace $out/lib/cmake/fmt/fmt-targets.cmake \
+        --replace "\''${_IMPORT_PREFIX}/include" "$dev/include"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
