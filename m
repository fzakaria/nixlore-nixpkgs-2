From: "dpzmick" <dpzmick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3 on aarch64-darwin segfaults when terminal window resized
Date: Mon, 28 Nov 2022 00:15:06 +0000
Message-ID: <203376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203376
X-GitHub-Login: dpzmick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When nixpkg's python3 is run in an iTerm2/Terminal window on MacOS Montery 12.6, and the iTerm2/Terminal window is resized, the python process crashes. Presumably something is broken in the SIGWINCH handler.

I've collected the following backtrace from lldb:
```
(lldb) bt
* thread #1, queue = 'com.apple.main-thread', stop reason = signal SIGABRT
  * frame #0: 0x0000000194d0ad98 libsystem_kernel.dylib`__pthread_kill + 8
    frame #1: 0x0000000194d3fee0 libsystem_pthread.dylib`pthread_kill + 288
    frame #2: 0x0000000194c7a340 libsystem_c.dylib`abort + 168
    frame #3: 0x0000000194b5c8c0 libsystem_malloc.dylib`malloc_vreport + 552
    frame #4: 0x0000000194b5ff34 libsystem_malloc.dylib`malloc_report + 64
    frame #5: 0x0000000194b4ecf4 libsystem_malloc.dylib`free + 300
    frame #6: 0x0000000105110d98 readline.cpython-310-darwin.so`call_readline + 720
    frame #7: 0x00000001055bf244 libpython3.10.dylib`PyOS_Readline + 228
    frame #8: 0x00000001055c1b50 libpython3.10.dylib`tok_nextc + 268
    frame #9: 0x00000001055bfb18 libpython3.10.dylib`tok_get + 160
    frame #10: 0x00000001055bfa58 libpython3.10.dylib`PyTokenizer_Get + 20
    frame #11: 0x000000010559954c libpython3.10.dylib`_PyPegen_fill_token + 68
    frame #12: 0x000000010559d750 libpython3.10.dylib`_PyPegen_parse + 736
    frame #13: 0x000000010559a524 libpython3.10.dylib`_PyPegen_run_parser + 24
    frame #14: 0x000000010559aa6c libpython3.10.dylib`_PyPegen_run_parser_from_file_pointer + 284
    frame #15: 0x00000001056fd298 libpython3.10.dylib`PyRun_InteractiveOneObjectEx + 492
    frame #16: 0x00000001056fc884 libpython3.10.dylib`_PyRun_InteractiveLoopObject + 156
    frame #17: 0x00000001056fc72c libpython3.10.dylib`_PyRun_AnyFileObject + 76
    frame #18: 0x00000001056fd044 libpython3.10.dylib`PyRun_AnyFileExFlags + 68
    frame #19: 0x000000010571b664 libpython3.10.dylib`Py_RunMain + 2080
    frame #20: 0x000000010571b9c8 libpython3.10.dylib`pymain_main + 340
    frame #21: 0x000000010571ba54 libpython3.10.dylib`Py_BytesMain + 56
    frame #22: 0x00000001051d508c dyld`start + 520
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a Terminal.app window
2. `nix-shell -p python3`
3. `python3`
4. resize the window

### Expected behavior
No crash

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.14 MiB unpacked):
  /nix/store/hkbpg13kgrlj5zffq8iydsf7lblm1gkh-nix-info
  /nix/store/jglmpvc5yccmj4y49k64yp8i3w5axq5l-DarwinTools-1
copying path '/nix/store/jglmpvc5yccmj4y49k64yp8i3w5axq5l-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/hkbpg13kgrlj5zffq8iydsf7lblm1gkh-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(dpzmick): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203376
