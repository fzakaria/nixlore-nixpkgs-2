From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve.beta: init at 17.4.6
Date: Thu, 16 Mar 2023 22:16:59 +0000
Message-ID: <167113.c1472830358@nixpkgs.nixlore.dev>
In-Reply-To: <167113@nixpkgs.nixlore.dev>
References: <167113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167113#issuecomment-1472830358
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any movement on this? 18 has been released since.

FWIW, with the following patch on top of this PR:

```diff
diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index e4c4c8dbf8a..6863d5f58fe 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -10,11 +10,11 @@ in
 rec {
 
   stable = generic {
-    version = "17.4.6";
+    version = "18.1.4";
     pname = "davinci-resolve";
-    downloadid = "0e34f66357634628b918e96b6680c137";
+    downloadid = "6449dc76e0b845bcb7399964b00a3ec4";
     referid = "95925530c5fd4572a47debdcdc2e3f23";
-    outputHash = "0cxhvn2i6j0ji2wk3qwq3gc70vx3vfvh5hn81l7km9n9kfxbc0nd";
+    outputHash = "02z4zv4y9601y3svkyli6w1i3n5wjcvn8qrn5i33gbsb3vbr6hn9";
   };
 
   beta = generic {
diff --git a/pkgs/applications/video/davinci-resolve/generic.nix b/pkgs/applications/video/davinci-resolve/generic.nix
index 1d640839e6c..91e520f0c04 100644
--- a/pkgs/applications/video/davinci-resolve/generic.nix
+++ b/pkgs/applications/video/davinci-resolve/generic.nix
@@ -23,6 +23,8 @@
 , xkeyboard_config
 , glib
 , libarchive
+, dbus
+, libxkbcommon
 , python
 }:
 
@@ -159,6 +161,13 @@ buildFHSUserEnv {
     glib
     libarchive
     xdg-utils # xdg-open needed to open URLs
+    dbus.lib
+    libxkbcommon
+    xorg.xcbutil
+    xorg.xcbutilimage
+    xorg.xcbutilkeysyms
+    xorg.xcbutilrenderutil
+    xorg.xcbutilwm
     python
     # currently they want python 3.6 which is EOL
     #python3
```

I can build 18 (I am not sure why these libs are now required, even though Resolve seems to ship them itself). However, running it displays a splash screen for a short while, and then segfaults: [see debug logs](https://gist.github.com/justinas/8ead84b667f4911aa1294250355163a2). This seems to happen on machines with both NVIDIA and AMD GPUs.

This caught my eye: `Failed to load Fairlight dynamic library`, but the same message appears with 17 (which works fine).
