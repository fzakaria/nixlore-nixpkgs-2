From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aumix: fix build when not using GTK
Date: Fri, 07 Oct 2022 19:18:06 +0000
Message-ID: <194969.patch.9047260b6393@nixpkgs.nixlore.dev>
In-Reply-To: <194969@nixpkgs.nixlore.dev>
References: <194969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194969/commits/9047260b63938c428ca9caa2ccc93b27642403d1
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/aumix/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/aumix/default.nix b/pkgs/applications/audio/aumix/default.nix
index e3e1ec74ffd3..6127cb7e6929 100644
--- a/pkgs/applications/audio/aumix/default.nix
+++ b/pkgs/applications/audio/aumix/default.nix
@@ -28,10 +28,13 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = lib.optionals gtkGUI [ pkg-config ];
+
   buildInputs = [ gettext ncurses ]
     ++ lib.optionals gtkGUI [ gtk2 ];
 
+  configureFlags = lib.optionals (!gtkGUI) ["--without-gtk"];
+
   meta = with lib; {
     description = "Audio mixer for X and the console";
     longDescription = ''
