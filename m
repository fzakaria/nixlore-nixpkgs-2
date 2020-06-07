From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty: link binary inside .app on darwin
Date: Sun, 07 Jun 2020 12:37:41 +0000
Message-ID: <89737.patch.9196506a551d@nixpkgs.nixlore.dev>
In-Reply-To: <89737@nixpkgs.nixlore.dev>
References: <89737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89737/commits/9196506a551dbcf8fe1e317da3934c9810e7b58c
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise you end up with two binaries, only one of which is stripped.
This causes an extra 4.3MB, because 'make app' does another cargo build
and copies that binary into the .app.
---
 pkgs/applications/misc/alacritty/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
index 9e04a738db30..ae80832a6a00 100644
--- a/pkgs/applications/misc/alacritty/default.nix
+++ b/pkgs/applications/misc/alacritty/default.nix
@@ -101,6 +101,8 @@ rustPlatform.buildRustPackage rec {
     if stdenv.isDarwin then ''
       mkdir $out/Applications
       cp -r $releaseDir/osx/Alacritty.app $out/Applications/Alacritty.app
+      # Overwrite binary inside .app with a link to the binary inside bin/
+      ln -sfn ../../../../bin/alacritty $out/Applications/Alacritty.app/Contents/MacOS/alacritty
     '' else ''
       install -D extra/linux/Alacritty.desktop -t $out/share/applications/
       install -D extra/logo/compat/alacritty-term.svg $out/share/icons/hicolor/scalable/apps/Alacritty.svg
