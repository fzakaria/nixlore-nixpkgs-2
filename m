From: "0xr0bert" <0xr0bert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh-powerlevel10k: warnings for root user
Date: Mon, 05 Sep 2022 12:08:53 +0000
Message-ID: <189845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189845
X-GitHub-Login: 0xr0bert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using as a root user the following error is produced: `(anon):zcompile:20: can't open file: /nix/store/7byxcyyyv38q95bmxb5i1sia39x79qsz-powerlevel10k-1.16.1/share/zsh-powerlevel10k/powerlevel9k.zsh-theme`.

This needs to be included, see https://github.com/romkatv/powerlevel10k/issues/528#issuecomment-591840678.

### Steps to reproduce

1. Use programs.zsh.promptInit = "source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
2. `sudo -i`


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.64, NixOS, 22.05 (Quokka), 22.05.2889.67e45078141`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189845
