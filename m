From: "kephas" <kephas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oh-my-fish: omf-install fails
Date: Sun, 22 Jan 2023 19:29:53 +0000
Message-ID: <212158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212158
X-GitHub-Login: kephas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
omf-install fails because it copies read-only files and directories from the Nix store (and the resulting installation cannot work without modifying the permissions)

### Steps To Reproduce
Steps to reproduce the behavior:
1. omf-install

### Expected behavior
The installation should suceed.

### Screenshots
```
pierre@force ~> omf-install
Checking for a sane environment...
Installing Oh My Fish to /home/pierre/.local/share/omf...
Writing bootstrap to /home/pierre/.config/fish/conf.d/omf.fish...
Setting up Oh My Fish configuration...
Updating https://github.com/oh-my-fish/packages-main master... Done!
Installing package default
fatal: could not create work tree dir '/home/pierre/.local/share/omf/pkg/default': Permission denied
Could not install default.
Install aborted: Error installing plugins

Oh My Fish installation failed
```

### Additional context
 ~/.local/share/omf/ files are all without write permission

### Notify maintainers
@AndersonTorres 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.153-20432-gaa06ea936644, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.1`
 - channels(pierre): `"nixpkgs"`
 - nixpkgs: `/home/pierre/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212158
