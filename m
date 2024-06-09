From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box86: init at 0.2.6
Date: Sun, 09 Jun 2024 14:43:07 +0000
Message-ID: <174113.c2156636688@nixpkgs.nixlore.dev>
In-Reply-To: <174113@nixpkgs.nixlore.dev>
References: <174113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174113#issuecomment-2156636688
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally got box86 to run vectoroids. So, box86 needs to be built with 32bit libraries and it uses 32bit arm libraries (or `armv7l-linux`) to run 32 bit x86 binaries (or `i686-linux`).

My x86 PC, with (`x86_64-linux`) can run 32 bit x86 code (`i686-linux`). My 64bit arm machine (or `aarch64-linux` machine), can also run 32bit arm code (`armv7l-linux`):
```bash
zsh ❯ zcat /proc/config.gz | grep CONFIG_COMPAT                                                     15:40:36

CONFIG_COMPAT=y
CONFIG_COMPAT_ALIGNMENT_FIXUPS=y
CONFIG_COMPAT_OLD_SIGACTION=y
CONFIG_COMPAT_32BIT_TIME=y
CONFIG_COMPAT_BINFMT_ELF=y
# CONFIG_COMPAT_BRK is not set
CONFIG_COMPAT_NETLINK_MESSAGES=y
```
Most aarch64 platforms can run 32bit code, but not all of them can.

It's because box86 needs a 32bit toolkit to be built that I had to use pkgsCross to build it in aarch64, and it will only run vectoroids for `i686-linux` platform, the usual way to force box86 to use 32bit libraries is with a chroot, but we can make it point to the libraries like this:
```bash
# in my `x86_64-linux` PC:
> nix-build "<nixpkgs>" --argstr system "i686-linux" -A vectoroids # creates results folder 
> ll
lrwxrwxrwx - root  9 jun 14:36  result -> /nix/store/v6d358nsnd16xf9hshvmq2pgn4frayyv-vectoroids-1.1.0
> nix copy --to ssh://root@10.0.10.238 /nix/store/v6d358nsnd16xf9hshvmq2pgn4frayyv-vectoroids-1.1.0 # send the `i686-linux` vectoroids package to the aarch64 server

# in my `aarch64-linux` server
> export LD_LIBRARY_PATH="$(for lib in SDL SDL_image SDL_mixer; do nix-build '<nixpkgs>' -A pkgsCross.armv7l-hf-multiplatform.${lib} --no-out-link; done | xargs -I {} echo -n {}/lib: | sed 's/:$//')"
> BOX86_LOG=1 box86 /nix/store/v6d358nsnd16xf9hshvmq2pgn4frayyv-vectoroids-1.1.0/bin/vectoroids
```
![image](https://github.com/NixOS/nixpkgs/assets/41551785/bd37ac6b-0d01-460a-8fc8-d92cf77be6b3)
```bash
> nix-shell -p file --run "file /nix/store/v6d358nsnd16xf9hshvmq2pgn4frayyv-vectoroids-1.1.0/bin/vectoroids"                                                                      
/nix/store/v6d358nsnd16xf9hshvmq2pgn4frayyv-vectoroids-1.1.0/bin/vectoroids: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/756q2acnjgi6ym709gw1f3jp0ciqwib1-glibc-2.39-52/lib/ld-linux.so.2, for GNU/Linux 3.10.0, not stripped
> nix-shell -p patchelf --command 'patchelf --print-needed /nix/store/v6d358nsnd16xf9hshvmq2pgn4frayyv-vectoroids-1.1.0/bin/vectoroids' 
libSDL-1.2.so.0
libpthread.so.0
libSDL_mixer-1.2.so.0
libSDL_image-1.2.so.0
libc.so.6
```
