From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?can=E2=80=98t_compile_frida_from_source_according_to_https://ni?= =?utf-8?q?xos.wiki/wiki/Frida?=
Date: Sun, 02 Oct 2022 02:11:39 +0000
Message-ID: <194018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194018
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
frida-env-chrootenv:prehonor@prehonor:~/frida$ make python-linux-x86_64
make[1]: Entering directory '/home/prehonor/frida'
. build/frida-env-linux-x86_64.rc && python3 /home/prehonor/frida/releng/meson/meson.py install -C build/tmp-linux-x86_64/frida-core
ninja: Entering directory `/home/prehonor/frida/build/tmp-linux-x86_64/frida-core'
[48/133] Generating src/compiler/frida-compiler-agent with a custom command
FAILED: src/compiler/agent.js src/compiler/snapshot.bin 
/home/prehonor/frida/frida-core/src/compiler/generate-agent.py /home/prehonor/frida/frida-core/src/compiler /home/prehonor/frida/build/tmp-linux-x86_64/frida-core/src/compiler linux 64 /home/prehonor/frida/build/sdk-linux-x86_64/bin/linux-x86_64/v8-mksnapshot-linux-x86_64

***
Failed to bootstrap the compiler agent:
        Command '['npm', 'install']' returned non-zero exit status 1.
It appears Node.js is not installed.
We need it for processing JavaScript code at build-time.
Check PATH or set NPM to the absolute path of your npm binary.
***

[50/133] Linking target lib/gadget/libfrida-gadget.so
ninja: build stopped: subcommand failed.
Could not rebuild /home/prehonor/frida/build/tmp-linux-x86_64/frida-core
make[1]: *** [Makefile.linux.mk:259: build/frida-linux-x86_64/lib/pkgconfig/frida-core-1.0.pc] Error 255
make[1]: Leaving directory '/home/prehonor/frida'
make: *** [Makefile:4: python-linux-x86_64] Error 2

```

### Steps To Reproduce
Steps to reproduce the behavior:
1. clone main branch from https://github.com/frida/frida/tree/main
2. cd frida  and touch a nix file as following ： https://pastebin.com/rX238uWx 
3. make python-linux-x86_64

### Expected behavior
build frida successfully



### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194018
