From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Seems impossible to configure kanata with universal keyboard settings, via current implementation of `services.kanata`
Date: Mon, 18 Sep 2023 05:22:11 +0000
Message-ID: <255809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255809
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1.

Try to configure `kanata` to work on all keyboards. Note that, although this is a common use case, trying to do so with the exposed API leads to errors. For instance:
```nix
    services.kanata = {
      enable = true;
      keyboards.default.config = ''
        (defsrc
          grv  1    2    3    4    5    6    7    8    9    0    -    =    bspc
          tab  q    w    e    r    t    y    u    i    o    p    [    ]    \
          caps a    s    d    f    g    h    j    k    l    ;    '    ret
          lsft z    x    c    v    b    n    m    ,    .    /    rsft
          lctl lmet lalt           spc            ralt rmet rctl)
  
        (deflayer qwerty
          grv  1    2    3    4    5    6    7    8    9    0    -    =    bspc
          tab  q    w    e    r    t    y    u    i    o    p    [    ]    \
          @cap a    s    d    f    g    h    j    k    l    ;    '    ret
          lsft z    x    c    v    b    n    m    ,    .    /    rsft
          lctl lmet lalt           spc            ralt rmet rctl)
  
        (defalias
          ;; tap within 100ms for capslk, hold more than 100ms for lctl
          cap (tap-hold 100 100 caps lctl))
      '';
    };
```
This code throws the following
```
       error: The option `services.kanata.keyboards.default.devices' is used but not defined.
Error: Failed to do switch
```
### Expected behavior

It's expected to have some way of declaratively configuring kanata, such that a given configuration block works for _all_ keyboards.

### Notify maintainers

@jian-lin

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.05 (Stoat), 23.05.20230915.360a7d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255809
