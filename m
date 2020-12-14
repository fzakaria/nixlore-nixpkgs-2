From: "NomisIV" <simon@nomisiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] blender: updated license, because of OptiX
Date: Mon, 14 Dec 2020 08:59:44 +0000
Message-ID: <106888.patch.7eff6be40c09@nixpkgs.nixlore.dev>
In-Reply-To: <106888@nixpkgs.nixlore.dev>
References: <106888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106888/commits/7eff6be40c09f173c547ab4088ccf78b3cb78817
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index f001e20a380e..001c730ba6c2 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -152,7 +152,8 @@ in stdenv.mkDerivation rec {
     homepage = "https://www.blender.org";
     # They comment two licenses: GPLv2 and Blender License, but they
     # say: "We've decided to cancel the BL offering for an indefinite period."
-    license = licenses.gpl2Plus;
+    # OptiX, enabled with cudaSupport, is non-free.
+    license = with licenses; [ gpl2Plus ] ++ optional cudaSupport unfree;
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
     maintainers = with maintainers; [ goibhniu veprbl ];
   };
