From: "zmrocze" <zmrocze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't overwrite `/etc/static/zshrc`.
Date: Tue, 12 Sep 2023 22:10:41 +0000
Message-ID: <254828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254828
X-GitHub-Login: zmrocze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Content of `/etc/zshrc` (symlinked to `/etc/static/zshrc`) is being written by the default nixos configuration.
It contains very custom definitions (for example aliases).
I can't overwrite it, tried
```
environment.etc."static/zshrc".source = lib.mkForce etc/zshrc
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Define your configuration like in this flake: [link](https://github.com/zmrocze/dotfiles/blob/b412ec6cb00bccc47870554ccfd0158c56a90d23/nixos/configuration.nix#L187)
2. Apply configuration (`just apply`)
3. `cat /etc/static/zshrc` shows unmodified content

### Expected behavior

I seemingly don't set any options influencing creation of that file.
I'd expect one of the options:
 - the content is easily configurable
 - I can forcibly overwrite the file like in the above (is my attempt buggy?)
 - there's nothing set implictly to `/etc/zshrc`, it's empty

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.112, NixOS, 22.11 (Raccoon), 22.11.20230524.99fe1b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/store/7q2y0jn33xijk9qn5v927vsc03csfjdp-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254828
