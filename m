From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gzdoom: fix libfluidsynth not loading
Date: Mon, 03 Oct 2022 20:15:39 +0000
Message-ID: <194285.patch.3e117af149cd@nixpkgs.nixlore.dev>
In-Reply-To: <194285@nixpkgs.nixlore.dev>
References: <194285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194285/commits/3e117af149cde4bd6ecb5a585872d15eadf7014d
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gzdoom/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index c2489e5d033e..c64e3dbe693b 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -16,6 +16,10 @@ let
 
     nativeBuildInputs = [ cmake pkg-config ];
 
+    buildInputs = [ fluidsynth ];
+
+    cmakeFlags = [ "-DDYN_FLUIDSYNTH=OFF" ];
+
     preConfigure = ''
       sed -i \
         -e "s@/usr/share/sounds/sf2/@${soundfont-fluid}/share/soundfonts/@g" \
