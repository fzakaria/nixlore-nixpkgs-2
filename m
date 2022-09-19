From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kicad-unstable: fix build by enabling EGL
Date: Mon, 19 Sep 2022 07:39:16 +0000
Message-ID: <191887.patch.a3336a44f5c3@nixpkgs.nixlore.dev>
In-Reply-To: <191887@nixpkgs.nixlore.dev>
References: <191887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191887/commits/a3336a44f5c3b789d0832c8817ece140ad2882d2
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wxwidgets (wxGTK?) somehow changed to support EGL by default
---
 pkgs/applications/science/electronics/kicad/base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index e2cc2bb7aeb1..cce72245bb34 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -80,6 +80,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    "-DKICAD_USE_EGL=ON"
   ]
   ++ optionals (withScripting) [
     "-DKICAD_SCRIPTING_WXPYTHON=ON"
