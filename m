From: "dark-ether" <dark-ether@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coq_nvim and chadtree neovim plugins are packaged improperly
Date: Sun, 16 Oct 2022 14:34:10 +0000
Message-ID: <196279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196279
X-GitHub-Login: dark-ether
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
both coq_nvim and chadtree are neovim plugins which need a command to be ran to setup them after which they can be used this isn't done currently so they are unusable without overriding the package or running neovim as root and using the commands.
### Steps To Reproduce
Steps to reproduce the behavior:
1. install neovim with the nixos module and include coq_nvim or chad as plugins
2. open neovim
3. see that you are greeted with an error

### Expected behavior
the install command should be included in the plugins so that it isn't necessary to run COQdeps or CHADdeps.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
although it asks for a neovim command by looking at various files and the installation instructions for chadtree it calls a shell with python3 -m PLUGIN deps where PLUGIn is either chadtree or coq
### Notify maintainers

@figsoda
@TomHotston
i am unsure who are the maintainers but those 2 showed in the git blame for coq nvim lines
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.2, NixOS, 22.11 (Raccoon), 22.11.20221015.1440069`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(eldritch): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196279
