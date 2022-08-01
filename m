From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alias TrueZen-nvim is still in vim-plugins
Date: Mon, 01 Aug 2022 11:24:32 +0000
Message-ID: <184552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184552
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building the TrueZen-nvim plugin on nixpkgs master leads to the evaluation error:

```
error: Alias TrueZen-nvim is still in vim-plugins
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build '.#vimPlugins.TrueZen-nvim'`

### Expected behavior

TrueZen-nvim builds.

### Additional context

It seems that the `TrueZen-nvim` attribute is deprecated, but the new attribute (`true-zen-nvim`) does not exist in `generated.nix`. I'm not sure what's going on here.

The change originates from https://github.com/NixOS/nixpkgs/pull/183091, but TrueZen-nvim was updated automatically.

### Notify maintainers

@teto since it seems like an update script issue?

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.20220727.d9536b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos-22.05"`
 - channels(minijackson): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184552
