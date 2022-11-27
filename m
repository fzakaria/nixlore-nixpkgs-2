From: "sporksmith" <sporksmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building rust lib with wasm-pack is not reproducible
Date: Sun, 27 Nov 2022 17:18:09 +0000
Message-ID: <112535.c1328298393@nixpkgs.nixlore.dev>
In-Reply-To: <112535@nixpkgs.nixlore.dev>
References: <112535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112535#issuecomment-1328298393
X-GitHub-Login: sporksmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Demo:

Initial setup of what's expected to be a pure shell environment:
```
$ cd `mktemp -d`
$ cat <<EOF > shell.nix
with (import (fetchTarball https://github.com/NixOS/nixpkgs/archive/8a7f50dee4ca6bb8a788c477b6253b762d9b7831.tar.gz) {});
mkShell {
  buildInputs = [
    nix
    rustup
    strace
  ];
}
EOF
$ echo 1.65.0 > rust-toolchain
$ nix-shell --pure
```
We use `strace` to examine what actually happens when we run `rustc`:
```
$ strace -e execve -f rustc --version > /dev/null
execve("/nix/store/0nn2s2i80jxlvfv2hbknpk9hkll98vlh-rustup-1.25.1/bin/rustc", ["rustc", "--version"], 0x7fffb7400f50 /* 77 vars */) = 0
execve("/nix/store/0nn2s2i80jxlvfv2hbknpk9hkll98vlh-rustup-1.25.1/bin/.rustup-wrapped", ["rustc", "--version"], 0x21e92a0 /* 78 vars */) = 0
execve("/home/jnewsome/.rustup/toolchains/1.65.0-x86_64-unknown-linux-gnu/bin/rustc", ["/home/jnewsome/.rustup/toolchain"..., "--version"], 0x55ef4eb3d710 /* 82 vars */) = 0
+++ exited with 0 +++
```
In the last `execve` we see that it ultimately executes a `rustc` in my home directory with the other per-user rustup toolchains.

In my case, this happens to be one that was installed from an older nix environment; it is hard-linked against a glibc 2.33 in the nix store:
```
$ ldd /home/jnewsome/.rustup/toolchains/1.65.0-x86_64-unknown-linux-gnu/bin/rustc | grep -E 'glibc.*=>'
	/nix/store/ff88p8pnhdmf8bflzbxldys21djw9dp0-glibc-2.33-56/lib/ld-linux-x86-64.so.2 => /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib64/ld-linux-x86-64.so.2 (0x00007f62bc544000)
```
This is surprising and problematic since the glibc in the current `--pure` nix shell is 2.35:
```
$ nix search nixpkgs#glibc
* legacyPackages.x86_64-linux.glibc (2.35-163)
```
If I override RUSTUP_HOME to force a fresh toolchain install, I get one linked against glibc 2.35 as expected.
```
$ strace -e execve -f -E RUSTUP_HOME=`pwd`/.rustup rustc --version > /dev/null
...
[pid 3786554] execve("/tmp/tmp.UHB2CtQKuD/.rustup/toolchains/1.65.0-x86_64-unknown-linux-gnu/bin/rustc", ["/tmp/tmp.UHB2CtQKuD/.rustup/tool"..., "--version"], 0x56404543f6c0 /* 83 vars */ <unfinished ...>
...
$ ldd /tmp/tmp.UHB2CtQKuD/.rustup/toolchains/1.65.0-x86_64-unknown-linux-gnu/bin/rustc | grep -E 'glibc.*=>'
	/nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/ld-linux-x86-64.so.2 => /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib64/ld-linux-x86-64.so.2 (0x00007fdf59d71000)
```
The last bit seems to fix the wasm-pack link errors for me, though I'm a bit unclear why; maybe rustc is hard-coded to link target binaries against the same glibc that it itself was linked against? In any case though, the root of the problem seems to be that the `rustup` package ends up installing wrappers around the rust toolchain that invoke non-deterministic binaries outside of the nix store.
