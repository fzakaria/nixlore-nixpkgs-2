From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/37] gtk3: fix static build
Date: Sun, 29 Aug 2021 17:59:58 +0000
Message-ID: <136107.patch.6e4446e1868e@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/6e4446e1868ea3e0dd143d9ebe09f06b96055373
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 2512632aa4fb..118efdedc0aa 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -209,6 +209,27 @@ in rec {
     NIX_LDFLAGS = " -lglib-2.0 -lpcre";
   });
 
+  gtk3 = (super.gtk3.override {
+    trackerSupport = false;
+    withGtkDoc = false;
+    # Symbol overlap between wayland and libXcursor
+    waylandSupport = false;
+    wayland = null;
+    wayland-protocols = null;
+  }).overrideAttrs (old: {
+    NIX_MESON_DEPENDENCY_STATIC = true;
+    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
+      super.pkg-config
+      super.mesonShlibsToStaticHook
+      gdk-pixbuf
+    ];
+    mesonFlags = (old.mesonFlags or []) ++ [
+      "-Dintrospection=false"
+      "-Dwayland_backend=false"
+    ];
+    NIX_CFLAGS_COMPILE = "-DG_LOG_DOMAIN=\"\"\"\"";
+  });
+
   harfbuzz = super.harfbuzz.overrideAttrs (old: {
     NIX_MESON_DEPENDENCY_STATIC = true;
     nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
