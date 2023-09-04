From: "Jacob Birkett" <spikespaz@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prismlauncher: add comments explaining new args
Date: Mon, 04 Sep 2023 03:48:22 +0000
Message-ID: <253218.patch.67d39bf14948@nixpkgs.nixlore.dev>
In-Reply-To: <253218@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218/commits/67d39bf149480fc5104269b26cf4e117ec9ff7cf
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/prismlauncher/wrapper.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
index fdf8f8cfd207a..f21aed9931b3c 100644
--- a/pkgs/games/prismlauncher/wrapper.nix
+++ b/pkgs/games/prismlauncher/wrapper.nix
@@ -25,8 +25,20 @@
 , msaClientID ? null
 , gamemodeSupport ? stdenv.isLinux
 , textToSpeechSupport ? stdenv.isLinux
+
+# The flag `withWaylandGLFW` enables runtime-checking of `WAYLAND_DISPLAY`;
+# if the option is enabled, a patched version of GLFW will be added to
+# `LD_LIBRARY_PATH` so that the launcher can use the correct one
+# depending on the desktop environment used.
 , withWaylandGLFW ? false
+# By default, this package uses a binary wrapper for `wrapQtAppsHook`.
+# Enabling `shellWrapper` will add `makeWrapper` to `nativeBuildInputs`,
+# causing `wrapQtAppsHook` to output a shell wrapper instead.
+# This is needed for checking environment variables at runtime
+# and modifying others if necessary (see above option for example).
+# Warning: This can make the program start slower, by about four milliseconds.
 , shellWrapper ? withWaylandGLFW
+
 , jdks ? [ jdk17 jdk8 ]
 , additionalLibs ? [ ]
 , additionalPrograms ? [ ]
