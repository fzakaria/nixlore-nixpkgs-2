From: "Benedict Aas" <x+g@shou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot: 3.4.4 -> 3.5
Date: Wed, 10 Aug 2022 13:36:36 +0000
Message-ID: <185916.patch.7e8cb31dd54c@nixpkgs.nixlore.dev>
In-Reply-To: <185916@nixpkgs.nixlore.dev>
References: <185916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185916/commits/7e8cb31dd54c1485909b48dc055aa63715e1f6f9
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We upgrade godot to version 3.5.

This needed a few changes to the `pkg_config_additions.patch`:

- Accounting for some structural changes in the patched file
- Removing `xext` as it's handled by the patched file itself
- Using `alsa` libs via `pkg-config`
- Using `libudev` libs via `pkg-config`
---
 pkgs/development/tools/godot/default.nix      |  4 +--
 .../tools/godot/pkg_config_additions.patch    | 30 ++++++++++---------
 2 files changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index 1bf38bbacf36..cb8d4385dc09 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "godot";
-  version = "3.4.4";
+  version = "3.5";
 
   src = fetchFromGitHub {
     owner = "godotengine";
     repo = "godot";
     rev = "${version}-stable";
-    sha256 = "sha256-3AESLzqozi7Fc80u8Ml3ergZMkIhHy4tNlRe/3FsE6k=";
+    sha256 = "sha256-aU5cTiz7OaM0fsv0EzJDUA1Es+Ei63CKLE6GVspJexc=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/tools/godot/pkg_config_additions.patch b/pkgs/development/tools/godot/pkg_config_additions.patch
index f5ab667f1808..171d0a6d6785 100644
--- a/pkgs/development/tools/godot/pkg_config_additions.patch
+++ b/pkgs/development/tools/godot/pkg_config_additions.patch
@@ -1,32 +1,34 @@
 diff --git a/platform/x11/detect.py b/platform/x11/detect.py
-index 91652aad55..d12389f9f2 100644
+index 1385780995..a7f0dffc07 100644
 --- a/platform/x11/detect.py
 +++ b/platform/x11/detect.py
-@@ -218,6 +218,11 @@ def configure(env):
+@@ -231,6 +231,10 @@ def configure(env):
+     env.ParseConfig("pkg-config xrandr --cflags --libs")
      env.ParseConfig("pkg-config xrender --cflags --libs")
      env.ParseConfig("pkg-config xi --cflags --libs")
-
-+    env.ParseConfig("pkg-config xext --cflags --libs")
 +    env.ParseConfig("pkg-config xfixes --cflags --libs")
 +    env.ParseConfig("pkg-config glu --cflags --libs")
 +    env.ParseConfig("pkg-config zlib --cflags --libs")
 +
+ 
      if env["touch"]:
          env.Append(CPPDEFINES=["TOUCH_ENABLED"])
-
-@@ -323,6 +328,7 @@ def configure(env):
-         print("Enabling ALSA")
+@@ -336,7 +340,7 @@ def configure(env):
+     if os.system("pkg-config --exists alsa") == 0:  # 0 means found
          env["alsa"] = True
          env.Append(CPPDEFINES=["ALSA_ENABLED", "ALSAMIDI_ENABLED"])
-+        env.ParseConfig("pkg-config alsa --cflags --libs")
+-        env.ParseConfig("pkg-config alsa --cflags")  # Only cflags, we dlopen the library.
++        env.ParseConfig("pkg-config alsa --cflags --libs")  # Only cflags, we dlopen the library.
      else:
-         print("ALSA libraries not found, disabling driver")
-
-@@ -340,6 +346,7 @@ def configure(env):
+         print("Warning: ALSA libraries not found. Disabling the ALSA audio driver.")
+ 
+@@ -352,7 +356,7 @@ def configure(env):
+         if env["udev"]:
              if os.system("pkg-config --exists libudev") == 0:  # 0 means found
-                 print("Enabling udev support")
                  env.Append(CPPDEFINES=["UDEV_ENABLED"])
-+                env.ParseConfig("pkg-config libudev --cflags --libs")
+-                env.ParseConfig("pkg-config libudev --cflags")  # Only cflags, we dlopen the library.
++                env.ParseConfig("pkg-config libudev --cflags --libs")  # Only cflags, we dlopen the library.
              else:
-                 print("libudev development libraries not found, disabling udev support")
+                 print("Warning: libudev development libraries not found. Disabling controller hotplugging support.")
      else:
+
