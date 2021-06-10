From: "maratbn" <maratbn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Getting `error: The option 'programs.neovim' defined in '/etc/nixos/configuration.nix' does not exist.`
Date: Thu, 10 Jun 2021 05:48:10 +0000
Message-ID: <126443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126443
X-GitHub-Login: maratbn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I tried to install neovim by inserting `programs.neovim.enable = true;` into my `/etc/nixos/configuration.nix` as described at [https://nixos.wiki/wiki/Neovim](https://nixos.wiki/wiki/Neovim) but getting this error from `nixos-rebuild switch`.

**To Reproduce**
Steps to reproduce the behavior:
1. Become `root` user.
2. Open `/etc/nixos/configuration.nix`
2. Scroll down to the end of file.
3. Scroll up just above the last `}` and just below the line `system.stateVersion = ...` or insert a new line between these lines.
4. Insert: `programs.neovim.enable = true;`
5. Save the modified `/etc/nixos/configuration.nix` and exit.
6. Execute `nixos-rebuild switch`.  Observe the following output with errors:

        error: The option `programs.neovim' defined in `/etc/nixos/configuration.nix' does not exist.
        (use '--show-trace' to show detailed location information)
        building Nix...
        error: The option `programs.neovim' defined in `/etc/nixos/configuration.nix' does not exist.
        (use '--show-trace' to show detailed location information)
        building the system configuration...
        error: The option `programs.neovim' defined in `/etc/nixos/configuration.nix' does not exist.
        (use '--show-trace' to show detailed location information)


**Expected behavior**
According to  [https://nixos.wiki/wiki/Neovim](https://nixos.wiki/wiki/Neovim) (right where it currently says _Alternatively you can use the neovim module (merged in september 2020)._) unless I'm misunderstanding the instructions this should install Neovim and configure aliases to start it with `vi` and `vim`.

**Notify maintainers**
@teto 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.114, NixOS, 20.09.4064.1b688ca59ba (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.4064.1b688ca59ba"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
  programs/neovim.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126443
