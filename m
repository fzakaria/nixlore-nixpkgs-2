From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: filebot: `--mode interactive` doesn't work due to hardcoded `stty` path
Date: Mon, 29 Aug 2022 17:15:04 +0000
Message-ID: <188828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188828
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`--mode interactve` in filebot tries to execute `/bin/stty`. This fails on NixOS:
```
Bad Terminal: Cannot run program "/bin/stty": error=2, No such file or directory
```

From strace:
```
[pid 1796628] execve("/bin/stty", ["/bin/stty", "-g"], 0x7b97f7f29208 /* 49 vars */) = -1 ENOENT (No such file or directory)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `filebot -rename ... -non-strict --mode interactive`
2. Observe previous output 

### Expected behavior
`--mode interactive` works.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The filebot package is currently using `autoPatchelfHook`, but I'm not sure if it's feasible to fix this with a patch. Should `buildFHSUserEnv` be used instead?

### Notify maintainers
@gleber
@felschr

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60-hardened1, NixOS, 22.11 (Raccoon), 22.11.20220827.324c8aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(alex): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188828
