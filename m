From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNU parallel sem command does not work, behaves like parallel
Date: Mon, 01 Aug 2022 05:21:29 +0000
Message-ID: <184439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184439
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`sem` is a command that is part of the `parallel` package---it is equivalent to `parallel --semaphore`.  It is implemented as just a symlink to `parallel`, and it reads `$0` to determine whether it is being run as `sem` and if so enable the `--semaphore` flag.

On nixpkgs, `sem` just behaves like `parallel` instead of `parallel --semaphore`.  It seems this might have to do with the wrapper script, but I don't really know for sure.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install parallel
2. Run `sem echo foo`

In nixpkgs master, this prints:
```
parallel: Warning: Input is read from the terminal. You are either an expert
parallel: Warning: (in which case: YOU ARE AWESOME!) or maybe you forgot
parallel: Warning: ::: or :::: or -a or to pipe data into parallel. If so
parallel: Warning: consider going through the tutorial: man parallel_tutorial
parallel: Warning: Press CTRL-D to exit.
```

### Expected behavior
This should just run the echo command in the background, printing:

```
foo
```

### Additional context
Using sem built from nixpkgs 3f0a4d701eaa8a8043c72c2576dfa879b2d5df35.

### Notify maintainers
@pSub @vrthra @tomberek 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 22.05 (Quokka), 22.05.2099.1e5d0fbd82f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - channels(aaron): `"nixpkgs"`
 - nixpkgs: `/home/aaron/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184439
