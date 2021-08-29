From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/37] dconf: fix static build
Date: Sun, 29 Aug 2021 17:59:42 +0000
Message-ID: <136107.patch.d81e16e9077b@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/d81e16e9077bdd5475b99f6d448c0474e96f0aff
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 569e88b94a3c..e12f11b814c4 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -105,6 +105,11 @@ in rec {
     gssSupport = false;
   };
 
+  dconf = super.dconf.overrideAttrs (old: {
+    NIX_MESON_DEPENDENCY_STATIC = true;
+    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ super.mesonShlibsToStaticHook ];
+  });
+
   glib = super.glib.overrideAttrs (old: {
     NIX_MESON_DEPENDENCY_STATIC = true;
   });
