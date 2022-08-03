From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nix-tour: use electron.exec to run electron
Date: Wed, 03 Aug 2022 20:24:19 +0000
Message-ID: <185050.patch.c89cc317b15c@nixpkgs.nixlore.dev>
In-Reply-To: <185050@nixpkgs.nixlore.dev>
References: <185050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185050/commits/c89cc317b15c6f0bc473458227aeac62b7cea248
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nix-tour/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/nix-tour/default.nix b/pkgs/applications/misc/nix-tour/default.nix
index b7485255b8a8..cf6fdc495a87 100644
--- a/pkgs/applications/misc/nix-tour/default.nix
+++ b/pkgs/applications/misc/nix-tour/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     install -d $out/bin $out/share/nix-tour
     cp -R * $out/share/nix-tour
-    makeWrapper ${electron}/bin/electron $out/bin/nix-tour \
+    makeWrapper ${electron.exec} $out/bin/nix-tour \
       --add-flags $out/share/nix-tour/electron-main.js
   '';
 
