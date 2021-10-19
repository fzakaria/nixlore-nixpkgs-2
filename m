From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtile doesn't restart because the patch was removed
Date: Tue, 19 Oct 2021 21:42:00 +0000
Message-ID: <139568.c947128159@nixpkgs.nixlore.dev>
In-Reply-To: <139568@nixpkgs.nixlore.dev>
References: <139568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139568#issuecomment-947128159
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think most of this can be done in the wrapper. I was hoping that buildenv would solve the issue as the python interpreter would have all of the dependencies it would need.

I dug a little deeper and found the cause to be the following:

Qtile restarts with sys.executable, which leads to the following full command on my machine (ignore the package name, not important here):
```
/nix/store/26c9fqxv1pnsdak1y96bmgps90a6gglk-qtile-0.18.2-wayland/bin/python3.8 /nix/store/2ylhgzbzpfa5zm11ibwz3147gvsasbcw-python3.8-qtile-0.18.2-wayland/bin/qtile start
```

This results in a syntax error

```
File "/nix/store/2ylhgzbzpfa5zm11ibwz3147gvsasbcw-python3.8-qtile-0.18.2-wayland/bin/qtile", line 2
    export PATH='/nix/store/32q6ryrb860sksdi1al5djg3pgcpq92l-python3-3.8.11/bin:/nix/store/2ylhgzbzpfa5zm11ibwz3147gvsasbcw-python3.8-qtile-0.18.2-wayland/bin:/nix/store/n5j5fjn60nhck658j9ab84k8n9z24n1r-systemd-247.6/bin:/nix/store/l3r0pkp1gyi5yz21a9c0pc082w190987-libinput-1.16.4-bin/bin:/nix/store/sd2926girsnmxk4amjby4d7h6lghlb8c-python3.8-pywayland-v0.4.7/bin:/nix/store/gc5xyf506s9apmn2k1k6rll8521l97p0-wayland-1.19.0-bin/bin:/nix/store/9w0vim093yahm7fbml7xr9wgzadpql1s-libxkbcommon-1.3.0/bin:/nix/store/7v388c37vzgyllnm9qp2x88q66a26713-cairo-1.16.0-dev/bin:/nix/store/y0p9gpk51gds595q1m3cb7wscr3znx2v-freetype-2.10.4-dev/bin:/nix/store/k0wh42ls7blspkc7mmpgwwp9c9a7zcbl-bzip2-1.0.6.0.2-bin/bin:/nix/store/bid5jacyr52nk2bpvbzkk6s32vl05kny-libpng-apng-1.6.37-dev/bin:/nix/store/whl1zahn1q7605ammalx33hms9ds5q1k-fontconfig-2.13.92-bin/bin:/nix/store/fjwzjdl8gk0s19awf486gns06lwgp6ys-expat-2.2.10-dev/bin:/nix/store/jqjdkgwf49q3vlbgh3qsjmz5569hnrj8-glib-2.68.4-dev/bin:/nix/store/hng9vklzx5pgrf25cnl4pfc0gzsvv62b-gettext-0.21/bin:/nix/store/j77gd73psb8dchgwcyk3i2flncqbgimk-glib-2.68.4-bin/bin'${PATH:+':'}$PATH
           ^
SyntaxError: invalid syntax
```

So it's trying to execute a bash script through python, which leads to a syntax error.

I see some related issues on nixpkgs, https://github.com/NixOS/nixpkgs/issues/64358, https://github.com/NixOS/nixpkgs/issues/42924. Do you have any idea how to continue?

Edit: To add, we could re-introduce a patch like this (this is for current qtile master)

```diff
diff --git a/libqtile/core/lifecycle.py b/libqtile/core/lifecycle.py
index 3717e75d..d2b92bde 100644
--- a/libqtile/core/lifecycle.py
+++ b/libqtile/core/lifecycle.py
@@ -25,7 +25,7 @@ class LifeCycle:

     def _atexit(self) -> None:
         if self.behavior is Behavior.RESTART:
-            argv = [sys.executable] + sys.argv
+            argv = sys.argv
             if '--no-spawn' not in argv:
                 argv.append('--no-spawn')
             argv = [s for s in argv if not s.startswith('--with-state')]
@@ -33,7 +33,7 @@ class LifeCycle:
                 argv.append('--with-state=' + self.state_file)
             logger.warning('Restarting Qtile with os.execv(...)')
             # No other code will execute after the following line does
-            os.execv(sys.executable, argv)
+            os.execv(sys.argv[0], argv)
         elif self.behavior is Behavior.TERMINATE:
             logger.warning('Qtile will now terminate')
         elif self.behavior is Behavior.NONE:
```

But the whole idea was that we wanted to get rid of the patches :/
