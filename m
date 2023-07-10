From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapGAppsHook4: fix gtk4 for the wrong system
Date: Mon, 10 Jul 2023 21:28:41 +0000
Message-ID: <242720.patch.0b96527d9a2d@nixpkgs.nixlore.dev>
In-Reply-To: <242720@nixpkgs.nixlore.dev>
References: <242720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242720/commits/0b96527d9a2d19c5055d8540918f2dce8a1fe9da
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk3(gtk4) is in depsTargetTargetPropagated while without splicing this
gtk3(gtk4) will be for hostTarget
and when wrapGAppsHook4 is in nativeBuildInputs
packages in depsTargetTargetPropagated will be treated like buildInputs

fixes pkgsCross.aarch64-multiplatform.gnome.zenity
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cbaa8c67d44..37f3bfb16be2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1295,7 +1295,7 @@ with pkgs;
     makeWrapper = makeBinaryWrapper;
   };
 
-  wrapGAppsHook4 = wrapGAppsHook.override { gtk3 = gtk4; };
+  wrapGAppsHook4 = wrapGAppsHook.override { gtk3 = __splicedPackages.gtk4; };
 
   wrapGAppsNoGuiHook = wrapGAppsHook.override { isGraphical = false; };
 
