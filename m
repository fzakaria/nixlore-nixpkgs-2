From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scan-build from libclang unable to find ccc-analyzer
Date: Sun, 19 Dec 2021 21:32:38 +0000
Message-ID: <151367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151367
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`scan-build` program from `libclang` looks for `ccc-analyzer` in `../libexec` but it is installed into a different output.

### Steps To Reproduce
```
$ nix-build -A libclang.all
$ result/bin/scan-build -o /tmp/foo echo
scan-build: 'ccc-analyzer' does not exist at '/nix/store/54fwpd1lsgr1kadg9989cvafqkzfsqm8-clang-7.1.0/bin/ccc-analyzer'
```

### Expected behaviour
`scan-build` should find `ccc-analyzer`.

### Additional context

It works with `scan-build` from `clang-analyzer`:

```
$ nix-build -A clang-analyzer
$ result/bin/scan-build -o /tmp/foo echo
scan-build: Using '/nix/store/52w8z9p8m5idz4fsh9y1znmms59da8ba-clang-wrapper-13.0.0/bin/clang' for static analysis
[…]
```

This is bug is especially annoying because when it is first on `PATH`, it shadows the working program.

### Possible solutions
- Remove `scan-build` from `libclang` so it has a canonical home in `clang-analyzer`.
- Patch [scan-build code](https://github.com/llvm/llvm-project/blob/555eacf75f21cd1dfc6363d73ad187b730349543/clang/tools/scan-build/bin/scan-build#L1898-L1899) to point to `lib` output.
- Move `ccc-analyzer` to `out` output.

### Notify maintainers
cc @lovek323 @7c6f434c @dtzWill  @primeos (libclang)
cc @thoughtpolice @Mic92 (clang-analyzer)

### Metadata
Nixpkgs a2e281f5770247855b85d70c43454ba5bff34613

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: libclang
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151367
