From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/37] harfbuzz: fix static build
Date: Sun, 29 Aug 2021 17:59:46 +0000
Message-ID: <136107.patch.a261d962d988@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/a261d962d988795bc85693134138ca38d27e25b6
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index e0a7776673c2..5424c2c1b982 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -140,6 +140,13 @@ in rec {
     NIX_MESON_DEPENDENCY_STATIC = true;
   });
 
+  harfbuzz = super.harfbuzz.overrideAttrs (old: {
+    NIX_MESON_DEPENDENCY_STATIC = true;
+    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
+      super.mesonShlibsToStaticHook
+    ];
+  });
+
   json-glib = super.json-glib.overrideAttrs (old: {
     NIX_MESON_DEPENDENCY_STATIC = true;
   });
