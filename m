From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdomirror: fix build failure by applying patch from GH #5
Date: Wed, 11 May 2022 03:23:31 +0000
Message-ID: <172441.patch.de559a30b786@nixpkgs.nixlore.dev>
In-Reply-To: <172441@nixpkgs.nixlore.dev>
References: <172441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172441/commits/de559a30b786051d41d8eaa20c0d34b1bef48042
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A recent change to xdg-shell-client-protocol causes a build failure.
This was reported upstream as GH #5.  User @AlexBMJ posted a two-line
fix in that issue, but the developer has not yet responded:

https://github.com/progandy/wdomirror/issues/5#issuecomment-1103265438
---
 .../wayland/wdomirror/configure-bounds.patch      | 15 +++++++++++++++
 pkgs/tools/wayland/wdomirror/default.nix          |  9 +++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/wayland/wdomirror/configure-bounds.patch

diff --git a/pkgs/tools/wayland/wdomirror/configure-bounds.patch b/pkgs/tools/wayland/wdomirror/configure-bounds.patch
new file mode 100644
index 000000000000..c42563741df7
--- /dev/null
+++ b/pkgs/tools/wayland/wdomirror/configure-bounds.patch
@@ -0,0 +1,15 @@
+From https://github.com/progandy/wdomirror/issues/5#issuecomment-1103265438
+
+--- a/main.c
++++ b/main.c
+@@ -409,9 +409,12 @@ xdg_toplevel_handle_close(void *data, struct xdg_toplevel *xdg_toplevel)
+   ctx->quit = true;
+ }
+
++static void xdg_toplevel_handle_configure_bounds(void *data, struct xdg_toplevel *toplevel, int32_t width, int32_t height) {}
++
+ static const struct xdg_toplevel_listener xdg_toplevel_listener = {
+   xdg_toplevel_handle_configure,
+   xdg_toplevel_handle_close,
++  xdg_toplevel_handle_configure_bounds,
+ };
diff --git a/pkgs/tools/wayland/wdomirror/default.nix b/pkgs/tools/wayland/wdomirror/default.nix
index 8fddf51f539d..67d8a7cf299a 100644
--- a/pkgs/tools/wayland/wdomirror/default.nix
+++ b/pkgs/tools/wayland/wdomirror/default.nix
@@ -23,6 +23,15 @@ stdenv.mkDerivation {
 
   buildInputs = [ wayland ];
 
+  patches = [
+    # A recent change to xdg-shell-client-protocol causes a build
+    # failure.  This was reported upstream as GH #5.  User @AlexBMJ
+    # posted the following two-line fix in that issue, but the
+    # developer has not yet responded:
+    # https://github.com/progandy/wdomirror/issues/5#issuecomment-1103265438
+    ./configure-bounds.patch
+  ];
+
   installPhase = ''
     runHook preInstall
     install -m755 -D wdomirror $out/bin/wdomirror
