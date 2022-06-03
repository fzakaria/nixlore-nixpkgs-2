From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `.zshenv` not loaded in tty's when zsh is the default login shell
Date: Fri, 03 Jun 2022 13:20:45 +0000
Message-ID: <176105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176105
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In NixOS when `zsh` is set as the default login-shell, the user specific `.zshenv` is not loaded in `tty`'s.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In `configuration.nix` add:
1.1.  `users.users.<current_user>.shell=pkgs.zsh`
1.2. `programs.zsh.enable=true`
2. Create a `.zshenv` file in `~/.config/zsh/.zshenv`
2.1. Put as the first line in the file `echo ZSHENV is loaded`
2. Make sure the config is applied then login in any tty shell (Ctr+Alt+F1/2/3/4..)
4. Once you log-in zsh will be loaded but the message `ZSHENV is loaded` will not be displayed

### Expected behavior
`~/.config/zsh/.zshenv` file is loaded and `ZSHENV is loaded` message is displayed before the prompt

### Additional context
If `zsh` is launched in the same tty (that has already `zsh` running) then the  `~/.config/zsh/.zshenv` file gets loaded correctly ( the message `ZSHENV is loaded` is displayed before the prompt).

### Notify maintainers
@oxij  @pSub

### Metadata
```console
simone@DELL-XPS-9570> nix-shell -p nix-info --run "nix-info -m"        ~/Documents/repos/NixOS
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.379.08950a6e29c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05.379.08950a6e29c, unstable-22.05pre378557.52dc75a4fee"`
 - channels(simone): `"unstable-22.05pre376877.d2fc6856824"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176105
