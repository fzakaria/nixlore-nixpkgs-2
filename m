From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: module kippo needs pkgs.kippo, but the later is removed.
Date: Wed, 06 Oct 2021 12:52:41 +0000
Message-ID: <140758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140758
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
kippo is an SSH honeypot service, here is the module definition: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/kippo.nix.
And of course, it needs the kippo package `pkgs.kippo`: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/kippo.nix#L57.

But now the module is broken because the `pkgs.kippo` was removed : (
Here is the commit: https://github.com/NixOS/nixpkgs/commit/1b213f321cdbfcf868b96fd9959c24207ce1b66a and corresponding PR: https://github.com/NixOS/nixpkgs/pull/117593.

Should we remove the broken module or re-pachaging the `pkgs.kippo`...?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add line `services.kippo.enable = true;` to `configuration.nix`
2. Do `sudo nixos-rebuild switch`
3. The error log says `pkgs.kippo` is not exists.

### Notify maintainers
I'm not found any maintainers from the module, the deleted package's maintainer is @tomberek 

### Metadata
```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.13-zen1, NixOS, 21.05.20211005.aff647e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - channels(root): `"agenix, nixos-21.05.3443.ee90403e147, nixos-hardware, nixos-unstable-21.11pre319562.c21ba4f7bb4"`
 - channels(vanilla): `"home-manager, nixpkgs-21.11pre320334.82155ff501c"`
 - nixpkgs: `/home/vanilla/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140758
