From: "punkeel" <punkeel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: LLVM 15.0.7 on macOS
Date: Mon, 10 Apr 2023 13:20:50 +0000
Message-ID: <225573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225573
X-GitHub-Login: punkeel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. MacOS M1
2. Install `llvm`

### Build log

https://gist.github.com/punkeel/b3419e2635d4429131b0b1b5489eb3b0
```
[4029/4029] Linking CXX executable unittests/tools/llvm-exegesis/LLVMExegesisTests
buildPhase completed in 13 minutes 47 seconds
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
check flags: -j10 check-all
[1/2] Preparing lit tests
[1/2] Running all regression tests
llvm-lit: /private/tmp/nix-build-llvm-15.0.7.drv-0/llvm-src-15.0.7/llvm/utils/lit/lit/TestingConfig.py:136: fatal: unable to parse config file '/private/tmp/nix-build-llvm-15.0.7.drv-0/llvm-src-15.0.7/llvm/test/lit.cfg.py', traceback: Traceback (most recent call last):
  File "/private/tmp/nix-build-llvm-15.0.7.drv-0/llvm-src-15.0.7/llvm/utils/lit/lit/TestingConfig.py", line 125, in load_from_path
    exec(compile(data, path, 'exec'), cfg_globals, None)
  File "/private/tmp/nix-build-llvm-15.0.7.drv-0/llvm-src-15.0.7/llvm/test/lit.cfg.py", line 447, in <module>
    sysctl_cmd = subprocess.Popen(cmd, stdout=subprocess.PIPE)
  File "/nix/store/cc705zcw6dly3zghdhd0m3cf1cn9a4r4-python3-3.10.9/lib/python3.10/subprocess.py", line 971, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/cc705zcw6dly3zghdhd0m3cf1cn9a4r4-python3-3.10.9/lib/python3.10/subprocess.py", line 1847, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'sysctl'

FAILED: CMakeFiles/check-all /tmp/nix-build-llvm-15.0.7.drv-0/llvm-src-15.0.7/llvm/build/CMakeFiles/check-all 
cd /tmp/nix-build-llvm-15.0.7.drv-0/llvm-src-15.0.7/llvm/build && /nix/store/2k748c8555bj2s4l4c2zan6rbshiqdpq-python3-3.10.9-env/bin/python3.10 /tmp/nix-build-llvm-15.0.7.drv-0/llvm-src-15.0.7/llvm/build/./bin/llvm-lit -svj10 --no-progress-bar --param polly_site_config=/tmp/nix-build-llvm-15.0.7.drv-0/llvm-src-15.0.7/llvm/build/tools/polly/test/lit.site.cfg --param polly_unit_site_config=/tmp/nix-build-llvm-15.0.7.drv-0/llvm-src-15.0.7/llvm/build/tools/polly/test/Unit/lit.site.cfg /tmp/nix-build-llvm-15.0.7.drv-0/llvm-src-15.0.7/llvm/build/tools/polly/test /tmp/nix-build-llvm-15.0.7.drv-0/llvm-src-15.0.7/llvm/build/utils/lit /tmp/nix-build-llvm-15.0.7.drv-0/llvm-src-15.0.7/llvm/build/test
ninja: build stopped: subcommand failed.
```
### Additional context

It seems to build properly, but fails when running tests.

I encounter this error when upgrading from LLVM 14.0.6 to LLVM 15.0.7.
I first encountered this issue when using the `22.11` channel. I am using the `unstable` channel, still broken.

### Notify maintainers

@dtzWill
@ericson2314
@lovek323
@primeos
@qyliss
@raitobezarius
@rrbutani
@sternenseemann

### Metadata
```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(maxime): `"stable-22.11-darwin, unstable"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225573
