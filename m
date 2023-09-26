From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caprine: remove redundant mainProgram specification
Date: Tue, 26 Sep 2023 17:00:34 +0000
Message-ID: <257474.patch.d40fb8811a56@nixpkgs.nixlore.dev>
In-Reply-To: <257474@nixpkgs.nixlore.dev>
References: <257474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257474/commits/d40fb8811a56bab650ee266c6c6e956857a928c7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove per-system meta.mainProgram specification.

So far, both Linux and Darwin version of Caprine names its executable
`caprine`.

Use `caprine` as the default mainProgam. Systems added in the future
could override this with custom meta attributes.
---
 .../instant-messengers/caprine-bin/build-from-appimage.nix       | 1 -
 .../networking/instant-messengers/caprine-bin/build-from-dmg.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix b/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix
index 4194f4c22887..104f39f4460b 100644
--- a/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix
+++ b/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix
@@ -43,6 +43,5 @@ in
 
   meta = metaCommon // {
     platforms = [ "x86_64-linux" ];
-    mainProgram = "caprine";
   };
 })
diff --git a/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-dmg.nix b/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-dmg.nix
index 3dc457c48826..6a53bba026c5 100644
--- a/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-dmg.nix
+++ b/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-dmg.nix
@@ -30,6 +30,5 @@ stdenvNoCC.mkDerivation {
 
   meta = metaCommon // {
     platforms = with lib.platforms; darwin;
-    mainProgram = "caprine";
   };
 }
