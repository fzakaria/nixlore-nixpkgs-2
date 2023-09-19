From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rio: add desktop file, icon
Date: Tue, 19 Sep 2023 13:54:14 +0000
Message-ID: <256123.patch.109cf31261a0@nixpkgs.nixlore.dev>
In-Reply-To: <256123@nixpkgs.nixlore.dev>
References: <256123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256123/commits/109cf31261a0e3c242280dd078f34e3847a72cee
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: #252814.
Co-authored-by: Cole Mickens <cole.mickens@gmail.com>
Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/applications/terminal-emulators/rio/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
index 6161b083bc15..f6f4ea919196 100644
--- a/pkgs/applications/terminal-emulators/rio/default.nix
+++ b/pkgs/applications/terminal-emulators/rio/default.nix
@@ -78,6 +78,10 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
+    install -D -m 644 misc/rio.desktop -t $out/share/applications
+    install -D -m 644 rio/src/screen/window/resources/images/logo.png \
+                      $out/share/icons/hicolor/scalable/apps/rio.png
+
     install -dm 755 "$terminfo/share/terminfo/r/"
     tic -xe rio,rio-direct -o "$terminfo/share/terminfo" misc/rio.terminfo
     mkdir -p $out/nix-support
