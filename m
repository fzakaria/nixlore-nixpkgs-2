From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidiaLegacy340 doesn't compile on nixos 20.03
Date: Thu, 18 Jun 2020 17:48:49 +0000
Message-ID: <91054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91054
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails like this:
```
Building linux driver against kernel: /nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev
NVIDIA: calling KBUILD...
make[1]: Entering directory '/nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/source'
make -C /nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/build -f /nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/source/Makefile modules
make[2]: Entering directory '/nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/build'
make -f /nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/source/Makefile syncconfig
if [ -f /nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/source/.config -o \
         -d /nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/source/include/config -o \
         -d /nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/source/arch/x86/include/generated ]; then \
        echo >&2 "***"; \
        echo >&2 "*** The source tree is not clean, please run 'make ARCH=x86_64 mrproper'"; \
        echo >&2 "*** in /nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/source";\
        echo >&2 "***"; \
        false; \
fi
make -f /nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/source/scripts/Makefile.build obj=scripts/basic
ln -fsn /nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/source source
ln: failed to create symbolic link 'source': Permission denied
make[3]: *** [/nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/source/Makefile:513: outputmakefile] Error 1
make[2]: *** [/nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/source/Makefile:677: include/config/auto.conf.cmd] Error 2
make[2]: *** [include/config/auto.conf.cmd] Deleting file 'include/config/tristate.conf'
make[2]: unlink: include/config/tristate.conf: Permission denied
make[2]: Leaving directory '/nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/build'
make[1]: *** [Makefile:179: sub-make] Error 2
make[1]: Leaving directory '/nix/store/aqhlc4090h91piddx42fzm6zdxxpqcjs-linux-5.4.45-dev/lib/modules/5.4.45/source'
NVIDIA: left KBUILD.
nvidia.ko failed to build!
```

The version that the derivation is pulling down is 107; the latest nvidia source is 108.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91054
