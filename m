From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: matplotlib 3.7.0 fails to evaluate for python 38
Date: Sat, 20 May 2023 19:01:21 +0000
Message-ID: <233069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233069
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
error: matplotlib-3.7.0 not supported for interpreter python3.8
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix repl`
2. `:lf path/to/nixpkgs`
3. `outputs.legacyPackages.x86_64-linux.python38Packages.matplotlib`

Error:
```
error: matplotlib-3.7.0 not supported for interpreter python3.8
«derivation
```

### Expected behavior

There should be a working matplotlib for 3.8, and the newer one for 3.9+, I guess

### Additional context

Commit `0d5041f8054a` caused this regression. For 3.7.0:
```
disabled = pythonOlder "3.9";
```

Latest matplotlib that worked for 3.8 is 3.6.2. [I tried to pack it](https://github.com/WhiteBlackGoose/nixpkgs/tree/matplotlib-3_6_2) by simply taking the old version of `matplotlib/default.nix` (before the said commit), which builds but fails to work with tk (I'm not sure tbh how to approach it).

### Notify maintainers

@lovek323 @veprbl 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.11, NixOS, 23.05 (Stoat), 23.05.20230417.f00994e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233069
