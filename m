From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binfmt armv7 not working on aarch64 linux on Apple M1 CPU
Date: Mon, 02 May 2022 18:20:50 +0000
Message-ID: <171297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171297
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
binfmt not working on aarch64 linux on Apple M1 CPU

Apple M1 CPU does not support aarch32/armv7 architecture:
https://news.ycombinator.com/item?id=27278019
```console
[root@nixos:~]# cat /run/binfmt/armv7l-linux
#!/nix/store/ldyxgarwyhqfvsck38g0s8caxqgmxcfk-bash-5.1-p16/bin/sh
exec -- /nix/store/ldyxgarwyhqfvsck38g0s8caxqgmxcfk-bash-5.1-p16/bin/bash -c '"$@"' -- "$@"
```
In `/run/binfmt/armv7l-linux` should be `qemu-arm` not just `bash`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A pkgsCross.armv7l-hf-multiplatform.hello`
2.
```console
[root@nixos:~]# ./result/bin/hello
-bash: ./result/bin/hello: cannot execute binary file: Exec format error

[root@nixos:~]# file ./result/bin/hello
./result/bin/hello: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /nix/store/s07i6932bbg7q9ddis3k6rx1i52jqjyh-glibc-armv7l-unknown-linux-gnueabihf-2.34-115/lib/ld-linux-armhf.so.3, for GNU/Linux 2.6.32, not stripped

[root@nixos:~]# qemu-arm ./result/bin/hello
Hello, world!
```
3. Add `boot.binfmt.emulatedSystems = [ "armv7l-linux" ];` into `/etc/nixos/configuration.nix`
4. `nixos-rebuild switch`
5. `./result/bin/hello` <- it cause infinite loop of `bash -> bash -> bash -> ...`
```console
[root@nixos:~]# strace -p 297658 -e execve
strace: Process 297658 attached
execve("/nix/store/ldyxgarwyhqfvsck38g0s8caxqgmxcfk-bash-5.1-p16/bin/bash", ["/nix/store/ldyxgarwyhqfvsck38g0s"..., "-c", "\"$@\"", "--", "./result/bin/hello"], 0x3f8a4210 /* 36 vars */) = 0
execve("./result/bin/hello", ["./result/bin/hello"], 0x14d7c210 /* 36 vars */) = 0
execve("/nix/store/ldyxgarwyhqfvsck38g0s8caxqgmxcfk-bash-5.1-p16/bin/bash", ["/nix/store/ldyxgarwyhqfvsck38g0s"..., "-c", "\"$@\"", "--", "./result/bin/hello"], 0xbdc3210 /* 36 vars */) = 0
execve("./result/bin/hello", ["./result/bin/hello"], 0x2e33e210 /* 36 vars */) = 0
execve("/nix/store/ldyxgarwyhqfvsck38g0s8caxqgmxcfk-bash-5.1-p16/bin/bash", ["/nix/store/ldyxgarwyhqfvsck38g0s"..., "-c", "\"$@\"", "--", "./result/bin/hello"], 0x1041d210 /* 36 vars */) = 0
execve("./result/bin/hello", ["./result/bin/hello"], 0x3543c210 /* 36 vars */) = 0
execve("/nix/store/ldyxgarwyhqfvsck38g0s8caxqgmxcfk-bash-5.1-p16/bin/bash", ["/nix/store/ldyxgarwyhqfvsck38g0s"..., "-c", "\"$@\"", "--", "./result/bin/hello"], 0x10f52210 /* 36 vars */) = 0
execve("./result/bin/hello", ["./result/bin/hello"], 0xe030210 /* 36 vars */) = 0
execve("/nix/store/ldyxgarwyhqfvsck38g0s8caxqgmxcfk-bash-5.1-p16/bin/bash", ["/nix/store/ldyxgarwyhqfvsck38g0s"..., "-c", "\"$@\"", "--", "./result/bin/hello"], 0x1599b210 /* 36 vars */) = 0
execve("./result/bin/hello", ["./result/bin/hello"], 0x24de4210 /* 36 vars */) = 0
execve("/nix/store/ldyxgarwyhqfvsck38g0s8caxqgmxcfk-bash-5.1-p16/bin/bash", ["/nix/store/ldyxgarwyhqfvsck38g0s"..., "-c", "\"$@\"", "--", "./result/bin/hello"], 0x10719210 /* 36 vars */) = 0
```
### Expected behavior
Possible to run armv7 binary using binfmt. Now it is not possible.

### Screenshots
https://user-images.githubusercontent.com/3074260/166302238-f4d90ef2-d7e8-45fd-baf9-cb645845b547.png

### Notify maintainers
@matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@nixos:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05.20220425.6a32390`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171297
