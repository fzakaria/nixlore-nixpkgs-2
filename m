From: "Emil \"AngryAnt\" Johansen" <git@eej.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] review fixes
Date: Wed, 10 Aug 2022 08:26:22 +0000
Message-ID: <185872.patch.76d491fd4520@nixpkgs.nixlore.dev>
In-Reply-To: <185872@nixpkgs.nixlore.dev>
References: <185872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185872/commits/76d491fd45206e2ab42b9b31bb4a247ac9f41ef3
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/avalonia-ilspy/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index 7b18bcb3529c..91c584762d89 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
   '';
   dontStrip = true;
 
-  desktopItem = makeDesktopItem {
+  desktopItems = [ (makeDesktopItem {
     name = "ILSpy";
     desktopName = "ILSpy";
     exec = "ILSpy";
@@ -87,8 +87,7 @@ stdenv.mkDerivation rec {
       "il"
       "assembly"
     ];
-  };
-  desktopItems = [ desktopItem ];
+  }) ];
 
   meta = with lib; {
     description = ".NET assembly browser and decompiler";
