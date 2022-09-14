From: "MahdiGMK" <MahdiGMK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: no icon in Ubuntu
Date: Wed, 14 Sep 2022 06:28:08 +0000
Message-ID: <191153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191153
X-GitHub-Login: MahdiGMK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed vscode package recently in my ubuntu machine but it shows default icon (gray box with white gear in the middle)
I even added `~/nix-profiles/share` and `~/.local/share to XDG_DATA_DIRS` and pasted `~/nix-profiles/share/applications/*.desktop` to `/.local/share/applications`
to have access to them in the menu

### Steps To Reproduce
Steps to reproduce the behavior:
installing the pachage : nix-env -iA nixpkgs.vscode
adding these lines to .bashrc : 
```bash
export XDG_DATA_DIRS=$XDG_DATA_DIRS':~/.nix-profile/share/'
export XDG_DATA_DIRS=$XDG_DATA_DIRS':~/.local/share/'
cp -f ~/.nix-profile/share/applications/*.desktop ~/.local/share/applications/
```
and then re logging in

### Expected behavior
I was expected to have vscode icon in menu and in the dock

### Screenshots
![Screenshot from 2022-09-14 10-49-24](https://user-images.githubusercontent.com/30409029/190075854-a6d954da-12fa-4055-bdc6-3484ff8c914e.png)

### Notify maintainers
@eadwu @Synthetica9 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/7wqmqgs9fpvzz95vrgfnsdpnd75h80xc-nix-info
copying path '/nix/store/7wqmqgs9fpvzz95vrgfnsdpnd75h80xc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-47-generic, Ubuntu, 22.04.1 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(mahdigmk): `"nixpkgs"`
 - nixpkgs: `/home/mahdigmk/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191153
