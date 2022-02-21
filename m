From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gnome.updateScript: allow updating to unstable releases
Date: Mon, 21 Feb 2022 18:13:44 +0000
Message-ID: <161260.patch.00ee56846b20@nixpkgs.nixlore.dev>
In-Reply-To: <161260@nixpkgs.nixlore.dev>
References: <161260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161260/commits/00ee56846b20c3d826ff659eaf4150d4484f9410
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is now possible to update to GNOME pre-release by simply running:

GNOME_UPDATE_STABILITY=unstable nix-shell maintainers/scripts/update.nix --arg predicate '(path: pkg: pkg.updateScript.name or null == "gnome-update-script")' --argstr keep-going true --argstr commit true
---
 pkgs/desktops/gnome/update.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/update.nix b/pkgs/desktops/gnome/update.nix
index 0b19f761a900..f5db71174ad8 100644
--- a/pkgs/desktops/gnome/update.nix
+++ b/pkgs/desktops/gnome/update.nix
@@ -21,7 +21,7 @@ let
     package_version="$3"
     version_policy="$4"
 
-    flvFlags=("$package_name" "$version_policy" "stable")
+    flvFlags=("$package_name" "$version_policy" "''${GNOME_UPDATE_STABILITY:-stable}")
 
     if (( $# >= 5 )); then
       upper_bound="$5"
