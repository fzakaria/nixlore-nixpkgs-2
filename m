From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: add desktop file, icon
Date: Fri, 01 Sep 2023 16:54:14 +0000
Message-ID: <252814.patch.67e75fdb8fc6@nixpkgs.nixlore.dev>
In-Reply-To: <252814@nixpkgs.nixlore.dev>
References: <252814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252814/commits/67e75fdb8fc658b0da0771a327c4fae65eb655a2
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/rio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
index 0de46add83140..49231b06f29c7 100644
--- a/pkgs/applications/terminal-emulators/rio/default.nix
+++ b/pkgs/applications/terminal-emulators/rio/default.nix
@@ -78,6 +78,9 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
+    install -D misc/rio.desktop -t $out/share/applications
+    install -D misc/logo.svg -t $out/share/icons/hicolor/scalable/apps/rio.svg
+
     install -dm 755 "$terminfo/share/terminfo/r/"
     tic -xe rio,rio-direct -o "$terminfo/share/terminfo" misc/rio.terminfo
     mkdir -p $out/nix-support
