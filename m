From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.12.1 -> 5.15.0
Date: Sat, 03 Dec 2022 22:02:46 +0000
Message-ID: <196410.c1336266320@nixpkgs.nixlore.dev>
In-Reply-To: <196410@nixpkgs.nixlore.dev>
References: <196410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196410#issuecomment-1336266320
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, late comment but instead of using `LD_LIBRARY_PATH` we can use a patch that fixes loading of X11:

##### fix-libx11-path.patch
``` patch
commit 692231f1bc1d7dd440b947715988cc61e4dfa10a
Author: Nicolas Berbiche <nicolas@normie.dev>
Date:   Tue Apr 5 02:12:29 2022 -0400

    xinit: use configuration time variable to retrieve libX11 so

diff --git a/ulauncher/utils/xinit.py b/ulauncher/utils/xinit.py
index d358533..cd51803 100644
--- a/ulauncher/utils/xinit.py
+++ b/ulauncher/utils/xinit.py
@@ -11,7 +11,7 @@ if IS_X11_COMPATIBLE:
     # discussion of this ABI version back to before 2009, 12 years prior to when this code was added.
     # Also, with most of the development focus on Wayland, the chance of a ABI version bump in X11 is
     # exceptionally small. Therefore, no additional fancy discovery methods are necessary.
-    x11 = cdll.LoadLibrary("libX11.so.6")
+    x11 = cdll.LoadLibrary("@libx11_path@")
 
     # In order to use any X11 calls from multiple threads, the X11 library must be initialized to use
     # mutex protection. XInitThreads() sets this up and must be called before any other X11
```
And substituting it:
##### ulauncher.nix
``` nix
{
  patches = [
    (pkgs.substituteAll {
      src = ./fix-libx11-path.patch;
      libx11_path = "${pkgs.xorg.x11}/lib/libX11${pkgs.stdenv.hostPlatform.extensions.sharedLibrary}";
    })
  ];
}
```
I don't feel like submitting a PR, so do whatever you want with this knowledge :)
