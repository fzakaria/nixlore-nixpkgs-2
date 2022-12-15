From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.nvidia_x11.settings is failing to build
Date: Thu, 15 Dec 2022 09:39:52 +0000
Message-ID: <206213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206213
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`linuxPackages.nvidia_x11.settings` is failing to build on the current master (7634c3250b6870e76f2e611cb95b72392add9aef). It seems like there's something off with the upstream makefile.

Trace:
```
make[1]: Entering directory '/build/source/src'
mkdir -p /nix/store/w68fkzs8q9bmi9gv36f264yb4h0ckps9-nvidia-settings-525.60.11/bin
install -m 755 _out/Linux_x86_64/nvidia-settings /nix/store/w68fkzs8q9bmi9gv36f264yb4h0ckps9-nvidia-settings-525.60.11/bin/nvidia-settings
mkdir -p /nix/store/w68fkzs8q9bmi9gv36f264yb4h0ckps9-nvidia-settings-525.60.11/lib
install -m 644 _out/Linux_x86_64/libnvidia-gtk2.so \
    /nix/store/w68fkzs8q9bmi9gv36f264yb4h0ckps9-nvidia-settings-525.60.11/lib/libnvidia-gtk2.so.525.60.11
install -m 644 _out/Linux_x86_64/libnvidia-gtk3.so \
    /nix/store/w68fkzs8q9bmi9gv36f264yb4h0ckps9-nvidia-settings-525.60.11/lib/libnvidia-gtk3.so.525.60.11
mkdir -p /nix/store/w68fkzs8q9bmi9gv36f264yb4h0ckps9-nvidia-settings-525.60.11/lib
install -m 644  \
    /nix/store/w68fkzs8q9bmi9gv36f264yb4h0ckps9-nvidia-settings-525.60.11/lib/
install: missing destination file operand after '/nix/store/w68fkzs8q9bmi9gv36f264yb4h0ckps9-nvidia-settings-525.60.11/lib/'
Try 'install --help' for more information.
make[1]: *** [Makefile:323: WAYLAND_LIB_install] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:23: install] Error 2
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

Current workaround: 

```nix
  hardware.nvidia.nvidiaSettings = false;
```

:upside_down_face: 

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A linuxPackages.nvidia_x11.settings`


### Notify maintainers
@ncfavier @Kiskae

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206213
