From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: arm: configure alignment traps
Date: Sat, 28 Oct 2023 09:18:46 +0000
Message-ID: <255804.r1702750700@nixpkgs.nixlore.dev>
In-Reply-To: <255804@nixpkgs.nixlore.dev>
References: <255804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255804#pullrequestreview-1702750700
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This fixes some build failures that aren't reproducible on real armv7l-linux hardware, for example (without this patch):
```
$ nix-build . --no-out-link --fallback -A pkgs.go_1_20 --system armv7l-linux
<...............................................>
skipping /nix/store/8c39rsznx424h47hbkvcq2ky2xxypmdm-go-1.17.13-linux-armv6l-bootstrap/share/go/src/debug/dwarf/testdata/line-clang-dwarf5.elf because its architecture (x64) differs from target (ARM)
skipping /nix/store/8c39rsznx424h47hbkvcq2ky2xxypmdm-go-1.17.13-linux-armv6l-bootstrap/share/go/src/debug/dwarf/testdata/line-clang.elf because its architecture (x64) differs from target (ARM)
skipping /nix/store/8c39rsznx424h47hbkvcq2ky2xxypmdm-go-1.17.13-linux-armv6l-bootstrap/share/go/bin/gofmt because it is statically linked
setting interpreter of /nix/store/8c39rsznx424h47hbkvcq2ky2xxypmdm-go-1.17.13-linux-armv6l-bootstrap/share/go/bin/go
Traceback (most recent call last):
  File "/nix/store/abi8iqnc9qsja58kcarlzxlfhlgmbjnw-auto-patchelf.py", line 365, in <module>
    main()
  File "/nix/store/abi8iqnc9qsja58kcarlzxlfhlgmbjnw-auto-patchelf.py", line 341, in main
    auto_patchelf(
  File "/nix/store/abi8iqnc9qsja58kcarlzxlfhlgmbjnw-auto-patchelf.py", line 278, in auto_patchelf
    dependencies += auto_patchelf_file(path, runtime_deps, append_rpaths)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/abi8iqnc9qsja58kcarlzxlfhlgmbjnw-auto-patchelf.py", line 215, in auto_patchelf_file
    subprocess.run(
  File "/nix/store/h3l23w1ai3d3dcsigdvxilldxvi34yx4-python3-3.11.5/lib/python3.11/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['patchelf', '--set-interpreter', '/nix/store/anmy6hh8aw3mz9nlkd9s0vwskkhm0p8k-glibc-2.38-23/lib/ld-linux-armhf.so.3', '/nix/store/8c39rsznx424h47hbkvcq2ky2xxypmdm-go-1.17.13-linux-armv6l-bootstrap/share/go/bin/go']' died with <Signals.SIGBUS: 7>.
/nix/store/faaqaa0xfqspkrn4f7dh1wv6x33jhdfg-stdenv-linux/setup: line 87: pop_var_context: head of shell_variables not a function context
/nix/store/faaqaa0xfqspkrn4f7dh1wv6x33jhdfg-stdenv-linux/setup: line 1459: pop_var_context: head of shell_variables not a function context
/nix/store/faaqaa0xfqspkrn4f7dh1wv6x33jhdfg-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/wfybqnzfqmqzrn66vv28a5r03y4drzl7-go-1.17.13-linux-armv6l-bootstrap.drv' failed with exit code 1;
       last 10 log lines:
       >     dependencies += auto_patchelf_file(path, runtime_deps, append_rpaths)
       >                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/abi8iqnc9qsja58kcarlzxlfhlgmbjnw-auto-patchelf.py", line 215, in auto_patchelf_file
       >     subprocess.run(
       >   File "/nix/store/h3l23w1ai3d3dcsigdvxilldxvi34yx4-python3-3.11.5/lib/python3.11/subprocess.py", line 571, in run
       >     raise CalledProcessError(retcode, process.args,
       > subprocess.CalledProcessError: Command '['patchelf', '--set-interpreter', '/nix/store/anmy6hh8aw3mz9nlkd9s0vwskkhm0p8k-glibc-2.38-23/lib/ld-linux-armhf.so.3', '/nix/store/8c39rsznx424h47hbkvcq2ky2xxypmdm-go-1.17.13-linux-armv6l-bootstrap/share/go/bin/go']' died with <Signals.SIGBUS: 7>.
       > /nix/store/faaqaa0xfqspkrn4f7dh1wv6x33jhdfg-stdenv-linux/setup: line 87: pop_var_context: head of shell_variables not a function context
       > /nix/store/faaqaa0xfqspkrn4f7dh1wv6x33jhdfg-stdenv-linux/setup: line 1459: pop_var_context: head of shell_variables not a function context
       > /nix/store/faaqaa0xfqspkrn4f7dh1wv6x33jhdfg-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/wfybqnzfqmqzrn66vv28a5r03y4drzl7-go-1.17.13-linux-armv6l-bootstrap.drv'.
error: 1 dependencies of derivation '/nix/store/njab93pn11yiy1hr0i3n1m7q9y2k65by-go-1.20.10.drv' failed to build
```
Tested on top of https://github.com/NixOS/nixpkgs/commit/63678e9f3d3afecfeafa0acead6239cdb447574c

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
