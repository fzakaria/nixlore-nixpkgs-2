From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binutils-unwrapped-all-targets does not include `as` on aarch64-darwin
Date: Fri, 18 Nov 2022 10:19:50 +0000
Message-ID: <201753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201753
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

binutils-unwrapped-all-targets does not include `as` on aarch64-darwin

### Steps To Reproduce
Steps to reproduce the behavior:
1. get aarch64-darwin platform
2. `file "$(nix eval --raw -f '<nixpkgs>' binutils-unwrapped-all-targets)/bin/as"`

### Expected behavior
`/nix/store/iiijz081lrslpg8b9w2py5mxz969xgr3-binutils-2.39/bin/as: Mach-O 64-bit executable arm64`

### Additional context
This is most likely oversight in binutils build system that GNU assembler does not support aarch64-darwin target, however all-targets should still contain GNU assembler that can assemble to other targets.

### Notify maintainers

@Ericson2314
@lovesegfault

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(jari): `"nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/jari/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201753
