From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/37] gobject-introspection: fix static build
Date: Sun, 29 Aug 2021 17:59:57 +0000
Message-ID: <136107.patch.f685fd3c800e@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/f685fd3c800ef97426d0082a53b9de5fe13bbf59
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 8f6963209943..2512632aa4fb 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -183,6 +183,32 @@ in rec {
     NIX_MESON_DEPENDENCY_STATIC = true;
   });
 
+  gobject-introspection = super.gobject-introspection.overrideAttrs (old: {
+    outputs = [ "out" "dev" "man" ];
+    NIX_MESON_DEPENDENCY_STATIC = true;
+    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
+      super.mesonShlibsToStaticHook
+    ];
+    postPatch = (old.postPatch or "") + ''
+      # Disable python bindings as they can't be build statically
+      sed -iE '/^giscanner_pymod = .*/,$d' giscanner/meson.build
+    '';
+    # Moving the GIR_DIR to $out to avoid cyclic dependencies between
+    postConfigure = ''
+      # $out/lib/gobject-introspeciton/libgirepository.a and $dev/share/gir-1.0
+      sed -iE 's=#define GIR_DIR.*=#define GIR_DIR "${placeholder "out"}/share/gir-1.0"=g' config.h
+    '';
+    postFixup = ''
+      mkdir -p "$out/share"
+      mv "$dev/share/gir-1.0" "$out/share"
+    '';
+    mesonFlags = (old.mesonFlags or []) ++ [
+      "-Dbuild_introspection_data=false"
+      "-Dgtk_doc=false"
+    ];
+    NIX_LDFLAGS = " -lglib-2.0 -lpcre";
+  });
+
   harfbuzz = super.harfbuzz.overrideAttrs (old: {
     NIX_MESON_DEPENDENCY_STATIC = true;
     nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
