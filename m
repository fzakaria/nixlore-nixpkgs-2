From: "satoqz" <satoqz@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: link binary on darwin
Date: Sun, 11 Dec 2022 20:01:04 +0000
Message-ID: <205673.patch.01d84d1aef9d@nixpkgs.nixlore.dev>
In-Reply-To: <205673@nixpkgs.nixlore.dev>
References: <205673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205673/commits/01d84d1aef9d7778883e9ca9e9d24decd66cd21f
X-GitHub-Login: satoqz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sioyek provides a cli interface, yet on darwin
the binary is not linked to `$out/bin`
---
 pkgs/applications/misc/sioyek/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
index bfa0fb1d5055..2cd85b5fd4e4 100644
--- a/pkgs/applications/misc/sioyek/default.nix
+++ b/pkgs/applications/misc/sioyek/default.nix
@@ -62,8 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
     cp pdf_viewer/keys_user.config sioyek.app/Contents/MacOS/
     cp tutorial.pdf sioyek.app/Contents/MacOS/
 
-    mkdir -p $out/Applications
+    mkdir -p $out/Applications $out/bin
     cp -r sioyek.app $out/Applications
+    ln -s $out/Applications/sioyek.app/Contents/MacOS/sioyek $out/bin/sioyek
   '' else ''
     install -Dm644 tutorial.pdf $out/share/tutorial.pdf
     cp -r pdf_viewer/shaders $out/share/
