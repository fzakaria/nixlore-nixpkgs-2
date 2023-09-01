From: "FrothyMarrow" <FrothyMarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lldb: unable to find support binaries directory on darwin
Date: Fri, 01 Sep 2023 20:26:35 +0000
Message-ID: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838
X-GitHub-Login: FrothyMarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On Darwin, lldb is unable to locate the support binaries directory. Trying to run lldb with a target executable results in it failing with `shell expansion failed (reason: could not get support executable directory for lldb-argdumper tool)`.

### Steps To Reproduce
1. Create a target `lldb ./test`
2. Run the target `(lldb) run`

### Expected behavior
Successfully runs the target executable.

### Additional context
The problem is Darwin specific because of the way lldb locates the `bin` directory. It expects the `lib` and `bin` to be present in the same directory as indicated in the comment [here](https://github.com/llvm/llvm-project/blob/fa1dc06a1b3997f025b0d81539c31a74e6b6ec79/lldb/source/Host/macosx/objcxx/HostInfoMacOSX.mm#L146_L152). As `lib` part of the derivation is a separate output, it cannot locate the `bin` directory and fails to run the executable.

### Notify maintainers
@rrbutani @reckenrode

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252838
