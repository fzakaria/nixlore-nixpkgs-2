From: "GKasparov" <mizozahr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] picom-next: changed to different file
Date: Tue, 19 Oct 2021 05:14:21 +0000
Message-ID: <142171.patch.0807431a1bab@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/0807431a1bab095040eadf7789cabb08f6f19873
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f6ffd073d29..18555a3a127f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28861,17 +28861,7 @@ with pkgs;
 
   picom = callPackage ../applications/window-managers/picom {};
 
-  picom-next = picom.overrideAttrs (oldAttrs: rec {
-  pname = "picom-next";
-    version = "unstable-2021-11-01";
-      src = fetchFromGitHub {
-      owner = "yshui";
-      repo = "picom";
-      rev = "fade045eadf171d2c732820d6ebde7d1943a1397";
-      sha256 = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
-  };
-    meta.maintainers = with maintainers; oldAttrs.maintainers ++ [ GKasparov ];
-  });
+  picom-next = callPackage ../applications/window-managers/picom/picom-next.nix { };
 
   xd = callPackage ../applications/networking/p2p/xd {};
 
