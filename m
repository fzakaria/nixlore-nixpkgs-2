From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.nvidia_x11.settings is failing to build
Date: Thu, 15 Dec 2022 18:48:08 +0000
Message-ID: <206213.c1353552177@nixpkgs.nixlore.dev>
In-Reply-To: <206213@nixpkgs.nixlore.dev>
References: <206213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206213#issuecomment-1353552177
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am building the derivation on NixOS with sandboxing enabled.

I can reproduce with the flake interface:

```
~/code-root/github.com/NixOS/nixpkgs (master*) » nix build .\#linuxPackages.nvidia_x11.settings                   1 ↵ ninjatrappeur@trantor
warning: Git tree '/home/ninjatrappeur/code-root/github.com/NixOS/nixpkgs' is dirty
error: builder for '/nix/store/b651iakjsc43n8j5j82dx628xcipc4lb-nvidia-settings-525.60.11.drv' failed with exit code 2;
       last 10 log lines:
       > install -m 644 _out/Linux_x86_64/libnvidia-gtk3.so \
       >     /nix/store/w68fkzs8q9bmi9gv36f264yb4h0ckps9-nvidia-settings-525.60.11/lib/libnvidia-gtk3.so.525.60.11
       > mkdir -p /nix/store/w68fkzs8q9bmi9gv36f264yb4h0ckps9-nvidia-settings-525.60.11/lib
       > install -m 644  \
       >     /nix/store/w68fkzs8q9bmi9gv36f264yb4h0ckps9-nvidia-settings-525.60.11/lib/
       > install: missing destination file operand after '/nix/store/w68fkzs8q9bmi9gv36f264yb4h0ckps9-nvidia-settings-525.60.11/lib/'
       > Try 'install --help' for more information.
       > make[1]: *** [Makefile:323: WAYLAND_LIB_install] Error 1
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:23: install] Error 2
       For full logs, run 'nix log /nix/store/b651iakjsc43n8j5j82dx628xcipc4lb-nvidia-settings-525.60.11.drv'.
```

Are you sure you're building this on top of https://github.com/NixOS/nixpkgs/commit/7634c3250b6870e76f2e611cb95b72392add9aef?

Looking at the makefile, the wayland detection does not seem too crazy:

```makefile
  WAYLAND_AVAILABLE := $(shell $(PKG_CONFIG) --exists wayland-client && echo 1)
```

Looking at the derivation closure, it seems like wayland-client (coming from the nixpkgs wayland derivation default output) seems to be already a dependency of nvidia-x11.

![Capture d’écran du 2022-12-15 19-46-21](https://user-images.githubusercontent.com/1219785/207942460-2f7eba18-8c27-4180-9d7d-b1a7d04fb6fd.png)
