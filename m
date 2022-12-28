From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: To get this archive, you need to download it!
Date: Wed, 28 Dec 2022 19:05:44 +0000
Message-ID: <208140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208140
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I just created a [PR ](https://github.com/NixOS/nixpkgs/pull/208137), so I tried to run `nixpkgs-review pr 208137` to check its health. It raised this problem:

> This nix expression requires that "snapdragonprofiler_external_linux.tar.gz" is
> already part of the store. To get this archive, you need to download it from:

which doesn't make sense at all! It should be able to download everything needed by itself! shouldn't it? This is the log
```
[nix-shell:~/dev/nixpkgs/pkgs/development/mobile/androidenv]$ nixpkgs-review pr 208137
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/208137/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
   8767d9e03f7..20083497d07  refs/pull/208137/head -> refs/nixpkgs-review/1
$ git worktree add /home/hadi/.cache/nixpkgs-review/pr-208137-1/nixpkgs fbc4d64b50e3c7879ddd506b72551b40df7209d4
Preparing worktree (detached HEAD fbc4d64b50e)
Updating files: 100% (33029/33029), done.
HEAD is now at fbc4d64b50e Merge pull request #207822 from quyse/vm_tools_ubuntu_2204
$ nix-env --option system x86_64-linux -f /home/hadi/.cache/nixpkgs-review/pr-208137-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 20083497d0744fab5439f9ebf5cf093fbb294f58
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/hadi/.cache/nixpkgs-review/pr-208137-1/nixpkgs -qaP --xml --out-path --show-trace --meta
5 packages updated:
adb-sync-unstable adbfs-rootless gnirehtet scrcpy snapdragon-profiler

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/hadi/.cache/nixpkgs-review/pr-208137-1/build.nix
error: builder for '/nix/store/dmn6qqjkf09jh2g4ng6mzdrl7p75ar13-snapdragonprofiler_external_linux.tar.gz.drv' failed with exit code 1;
       last 9 log lines:
       >
       > ***
       > This nix expression requires that "snapdragonprofiler_external_linux.tar.gz" is
       > already part of the store. To get this archive, you need to download it from:
       >   https://developer.qualcomm.com/software/snapdragon-profiler
       > and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/dmn6qqjkf09jh2g4ng6mzdrl7p75ar13-snapdragonprofiler_external_linux.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/n5a0b9n53q6xgqhn9n73y2s7qx208xx5-snapdragon-profiler-2021.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kij6r161c3q1z1p3qz0wg18y5a3cvwkc-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/208137

1 package failed to build:
snapdragon-profiler

4 packages built:
adb-sync adbfs-rootless gnirehtet scrcpy

error: build log of '/nix/store/n5a0b9n53q6xgqhn9n73y2s7qx208xx5-snapdragon-profiler-2021.2.drv' is not available
error: build log of '/nix/store/5yc3yq5qvz0grkydxa1fa3hxxgf8db3z-snapdragon-profiler-2021.2' is not available
$ /nix/store/gzd5wpvq9b5q5l3hvwpihgrhcrrllgi0-nix-2.11.1/bin/nix-shell /home/hadi/.cache/nixpkgs-review/pr-208137-1/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-208137-1]$ nix-store --add-fixed sha256 https://developer.qualcomm.com/software/snapdragon-profiler
error: getting status of 'https://developer.qualcomm.com/software/snapdragon-profiler': No such file or directory
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nixpkgs-review pr 208137`

### Expected behavior
Don't ask me to download anything manually!

### Notify maintainers
@jonringer @IvarWithoutBones

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.1, NixOS, 22.11 (Raccoon), 22.11.1137.dac57a4eccf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-hardware"`
 - channels(hadi): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208140
