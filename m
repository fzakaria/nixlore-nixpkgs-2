From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mathematica: Always use xcb qt backend
Date: Tue, 05 Apr 2022 18:14:58 +0000
Message-ID: <167383.patch.7d8cdb5b0996@nixpkgs.nixlore.dev>
In-Reply-To: <167383@nixpkgs.nixlore.dev>
References: <167383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167383/commits/7d8cdb5b0996944df743a8aff9b8a82b5ad9d287
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mathematica/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 6c34b5a0e30b..01836a602952 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -105,6 +105,8 @@ in stdenv.mkDerivation {
     "--set USE_WOLFRAM_LD_LIBRARY_PATH 1"
     # Fix xkeyboard config path for Qt
     "--set QT_XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb"
+    # Always use xcb as the QT backend, wayland doesn't work
+    "--set QT_QPA_PLATFORM xcb"
   ];
 
   unpackPhase = ''
