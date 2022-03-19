From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] snippetpixie: remove elementary-gtk-theme from buildInputs
Date: Sat, 19 Mar 2022 09:19:33 +0000
Message-ID: <164837.patch.2e80b3ffabe3@nixpkgs.nixlore.dev>
In-Reply-To: <164837@nixpkgs.nixlore.dev>
References: <164837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164837/commits/2e80b3ffabe31df07b80fded68fcea7f4be60bb5
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the theme to buildInputs does not ensure it to present
in XDG_DATA_DIRS. The app does not hardcode GTK theme so if
user has some GTK theme installed this won't work anyway.
---
 pkgs/tools/text/snippetpixie/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/text/snippetpixie/default.nix b/pkgs/tools/text/snippetpixie/default.nix
index ad323a575b9f..a83135b5024d 100644
--- a/pkgs/tools/text/snippetpixie/default.nix
+++ b/pkgs/tools/text/snippetpixie/default.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation rec {
     json-glib
     xorg.libXtst
     pantheon.granite
-    pantheon.elementary-gtk-theme
   ];
 
   doCheck = true;
