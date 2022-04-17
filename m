From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apparmor tools are broken (aa-genprof, aa-logprof, ...)
Date: Sun, 17 Apr 2022 14:38:38 +0000
Message-ID: <169056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169056
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A lot of apparmor tools doesn't work because they can't find a python module.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `security.apparmor.enable = true;`
2. `aa-genprof`

### Expected behavior
They should work.

### Additional context
```console
[user@system:~]$ aa-genprof
Traceback (most recent call last):
  File "/nix/store/37a49x53whgrnw3552cg7qik9wnj9mjp-apparmor-utils-3.0.4/bin/.aa-genprof-wrapped", line 22, in <module>
    import apparmor.aa as apparmor
ModuleNotFoundError: No module named 'apparmor'
```
### Notify maintainers

@joachifm @julm @thoughtpolice

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.27-xanmod1-tt, NixOS, 22.05 (Quokka), 22.05.20220416.75ad56b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-22.05pre347261.6d8215281b2"`
 - nixpkgs: `/nix/store/ps3i3zj8c9swr3a39kybnsv7ys0pw1p3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169056
