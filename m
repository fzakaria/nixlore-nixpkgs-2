From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust cargo building dufs hang on macos
Date: Sun, 11 Dec 2022 10:42:25 +0000
Message-ID: <205620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205620
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *dufs* `nix-env -i dufs`

### Build log
```
...
Finished cargoCheckHook
checkPhase completed in 17 minutes 41 seconds
installing
Executing cargoInstallHook
Finished cargoInstallHook
post-installation fixup
strip is /nix/store/1h2na9f44zhx8hn508mmvsigh16rg1v3-cctools-binutils-darwin-973.0.1/bin/strip
stripping (with command strip and flags -S) in  /nix/store/49isj22hhwn08k07rqkc0ayg3r0pv886-dufs-0.31.0/bin
patching script interpreter paths in /nix/store/49isj22hhwn08k07rqkc0ayg3r0pv886-dufs-0.31.0
```
### Additional context
1. It hangs on _patching script interpreter paths_, but there is only one binary file needless to be patched.
```console
❯ tree /nix/store/49isj22hhwn08k07rqkc0ayg3r0pv886-dufs-0.31.0
/nix/store/49isj22hhwn08k07rqkc0ayg3r0pv886-dufs-0.31.0
└── bin
    └── dufs

1 directory, 1 file
```
2. Building on Linux seems fine.
3. This hang is reproducible.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(monson): `"nixpkgs"`
 - nixpkgs: `/Users/monson/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205620
