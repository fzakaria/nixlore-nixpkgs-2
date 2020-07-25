From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fix svg again
Date: Sat, 25 Jul 2020 18:29:36 +0000
Message-ID: <93837.patch.4779dbaecdde@nixpkgs.nixlore.dev>
In-Reply-To: <93837@nixpkgs.nixlore.dev>
References: <93837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93837/commits/4779dbaecddee7569cca19386284e027312e0fc0
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/qtile/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index 2b5250bab4b5..42fe8809f2e8 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -43,7 +43,7 @@ pypa.buildPythonApplication {
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ glib libxcb cairo pango pypa.xcffib librsvg ]; # librsvg with the gdk-pixbuf hook provides GDK_PIXBUF_MODULE_FILE with svg support
+  buildInputs = [ glib libxcb cairo pango pypa.xcffib librsvg ]; 
 
   pythonPath = with pypa; [ xcffib cairocffi-xcffib setuptools setuptools_scm ]; 
 
@@ -62,6 +62,7 @@ pypa.buildPythonApplication {
     python3 ./libqtile/backend/x11/xcursors_ffi_build.py
 
     patchShebangs /build/source/bin/*
+    export GDK_PIXBUF_MODULE_FILE="${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" #TODO is there a better way to do this?
     #TODO figure out why tests fail nondeterministically, after fixing, pytest-rerunfailures will be unnecessary
     # error: xcffib.ConnectionException: xcb connection errors because of socket, pipe and other stream errors.
     xvfb-run -s '-screen 0 1024x768x24' pytest -vv --reruns 5
