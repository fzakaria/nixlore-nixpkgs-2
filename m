From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/37] gdk-pixbuf: fix static build
Date: Sun, 29 Aug 2021 17:59:45 +0000
Message-ID: <136107.patch.21f90278836c@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/21f90278836cf2a429f48695b46ee5c5156850cb
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index c5f2748bf507..e0a7776673c2 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -129,6 +129,13 @@ in rec {
     nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ super.mesonShlibsToStaticHook ];
   });
 
+  gdk-pixbuf = super.gdk-pixbuf.overrideAttrs (old: {
+    NIX_MESON_DEPENDENCY_STATIC = true;
+    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
+      super.mesonShlibsToStaticHook
+    ];
+  });
+
   glib = super.glib.overrideAttrs (old: {
     NIX_MESON_DEPENDENCY_STATIC = true;
   });
