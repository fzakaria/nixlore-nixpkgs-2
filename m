From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.pygame_sdl2: Remove build tag
Date: Sat, 06 May 2023 04:57:47 +0000
Message-ID: <230258.patch.18528304b2f8@nixpkgs.nixlore.dev>
In-Reply-To: <230258@nixpkgs.nixlore.dev>
References: <230258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230258/commits/18528304b2f82ed5c775883832505d1f9fd068e2
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame_sdl2/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pygame_sdl2/default.nix b/pkgs/development/python-modules/pygame_sdl2/default.nix
index 68636139c43d..444fe10dfea3 100644
--- a/pkgs/development/python-modules/pygame_sdl2/default.nix
+++ b/pkgs/development/python-modules/pygame_sdl2/default.nix
@@ -17,6 +17,11 @@ buildPythonPackage rec {
     rm -rf gen gen3
   '';
 
+  # Remove build tag which produces invaild version
+  postPatch = ''
+    sed -i '2d' setup.cfg
+  '';
+
   nativeBuildInputs = [
     SDL2.dev cython
   ];
