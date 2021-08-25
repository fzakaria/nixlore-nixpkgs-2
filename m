From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxPython: 4.1.0 -> 4.1.1
Date: Wed, 25 Aug 2021 00:12:59 +0000
Message-ID: <135607.c905058921@nixpkgs.nixlore.dev>
In-Reply-To: <135607@nixpkgs.nixlore.dev>
References: <135607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135607#issuecomment-905058921
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfmoraes yes, that fixed the problem. upstream issue https://github.com/wxWidgets/Phoenix/issues/1909

now i get this error:

```
[davidak@gaming:~/code/nixpkgs]$ nix run -f ~/code/nixpkgs/ python3Packages.wxPython_4_1
builder for '/nix/store/h1q5d9jj2x1yghbc0d4i04yva25gyqc8-python3.9-wxPython-4.1.1.drv' failed with exit code 127; last 10 log lines:
  python-config                            : /nix/store/nki9ywqzbvz68vr75kn2r7g1q84f5agy-python3-3.9.6/bin/python3.9-config 
  Asking python-config for pyext '--cflags --libs --ldflags' flags : 00:05:56 runner ['/nix/store/nki9ywqzbvz68vr75kn2r7g1q84f5agy-python3-3.9.6/bin/python3.9-config', '--cflags', '--libs', '--ldflags']
  yes 
  Testing pyext configuration                                      : 00:05:56 runner ['g++', '-fPIC', '-g', '-fwrapv', '-O3', '-I/nix/store/nki9ywqzbvz68vr75kn2r7g1q84f5agy-python3-3.9.6/include/python3.9', '-DPYTHONDIR="/usr/local/lib/python3.9/site-packages"', '-DPYTHONARCHDIR="/usr/local/lib/python3.9/site-packages"', '-DNDEBUG', '../test.cpp', '-c', '-o/build/wxPython-4.1.1/build/waf/3.9/gtk3/.conf_check_eaab107a0ad0c09fe99b0e743a890f00/testbuild/test.cpp.1.o']
  00:05:56 runner ['g++', '-shared', 'test.cpp.1.o', '-o/build/wxPython-4.1.1/build/waf/3.9/gtk3/.conf_check_eaab107a0ad0c09fe99b0e743a890f00/testbuild/testprog.cpython-39-x86_64-linux-gnu.so', '-Wl,-Bstatic', '-Wl,-Bdynamic', '-L/nix/store/nki9ywqzbvz68vr75kn2r7g1q84f5agy-python3-3.9.6/lib', '-lpthread', '-ldl', '-lcrypt', '-lncurses', '-lutil', '-lm', '-lm', '-lpthread', '-ldl', '-lcrypt', '-lncurses', '-lutil', '-lm', '-lm']
  yes 
  Command '/build/wxPython-4.1.1/build/wxbld/gtk3/wx-config --cflags' failed with exit code 127.
  /nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23/bin/sh: /build/wxPython-4.1.1/build/wxbld/gtk3/wx-config: No such file or directory
  Command '"/nix/store/nki9ywqzbvz68vr75kn2r7g1q84f5agy-python3-3.9.6/bin/python3.9" /build/wxPython-4.1.1/bin/waf-2.0.19 --verbose --wx_config=/build/wxPython-4.1.1/build/wxbld/gtk3/wx-config --verbose --gtk3 --python="/nix/store/nki9ywqzbvz68vr75kn2r7g1q84f5agy-python3-3.9.6/bin/python3.9" --out=build/waf/3.9/gtk3 configure build ' failed with exit code 127.
  Finished command: build_py (0m2.171s)
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/h1q5d9jj2x1yghbc0d4i04yva25gyqc8-python3.9-wxPython-4.1.1.drv' failed
```
