From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang and bindgen wrapper scripts override user-supplied target, inhibiting cross compilation.
Date: Sat, 19 Nov 2022 17:18:40 +0000
Message-ID: <201939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201939
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[clang] and clang-derived tools like [bindgen] are wrapped with a wrapper script that provides various flags to clang. Among these flags is `-target x86_64-unknown-linux-gnu` (presumably similar on other hosts), which overrides any user-supplied `-target` flag and thereby inhibits cross-compilation.

Cross-compiling a Nix package probably works fine, but invoking clang as a cross-compiler from within a Nix shell (which is my preferred development workflow) does not.

[clang]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/compilers/llvm/14/clang
[bindgen]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/tools/rust/bindgen

### Steps To Reproduce

Steps to reproduce the behavior:

```console
$ echo 'int main() { return 0; }' > main.c
$ nix-shell -p clang --run 'clang -target x86_64-pc-windows-gnu main.c'
$ file a.out
a.out: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/v6szn6fczjbn54h7y40aj7qjijq7j6dc-glibc-2.34-210/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, with debug_info, not stripped
```

This ought to be a PE executable for Windows, as that was specified as the target to clang.

We can further confirm this by explicitly asking clang what triple it is using:

```console
$ nix-shell -p clang --run 'clang -target x86_64-pc-windows-gnu -print-effective-triple'
x86_64-unknown-linux-gnu
```

Similar for bindgen:

```console
$ echo $'#ifndef _WIN32\n#error Target should be Windows.\n#endif' > main.h
$ nix-shell -p rust-bindgen --run 'bindgen main.h -- -target x86_64-pc-windows-gnu'
main.h:2:2: error: Target should be Windows.
```

(Running bindgen under strace also confirms that the wrapper script supplies `-target x86_64-unknown-linux-gnu` to bindgen, after the user-supplied arguments.)

### Expected behavior

The `-target` flag is forwarded to clang, instead of being overridden.

### Additional context

The offending flag seems to be supplied from `${nixpkgs.clang}/nix-support/cc-cflags`:

```console
$ cat /nix/store/mv04bx9vphybjx94mcci0z3a9v213spw-clang-wrapper-11.1.0/nix-support/cc-cflags
-target x86_64-unknown-linux-gnu -B/nix/store/65v2c245h5qa9mpc7dxhqkfjinl6phx0-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0 --gcc-toolchain=/nix/store/65v2c245h5qa9mpc7dxhqkfjinl6phx0-gcc-11.3.0  -B/nix/store/qhsckr7dihnn1cf1dgav2fmyy57m7nik-clang-11.1.0-lib/lib -resource-dir=/nix/store/mv04bx9vphybjx94mcci0z3a9v213spw-clang-wrapper-11.1.0/resource-root
```

### Notify maintainers

cc-wrapper has a [long history](https://github.com/NixOS/nixpkgs/blame/nixos-22.05/pkgs/build-support/cc-wrapper/cc-wrapper.sh) so I’m not sure. @symphorien last touched the bindgen wrapper, so maybe they know more about how this all works.

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.05 (Quokka), 22.05.3891.7269939a5d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Similar results with Nixpkgs pinned at `https://releases.nixos.org/nixos/22.05/nixos-22.05.3924.1b4722674c3/nixexprs.tar.xz`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201939
