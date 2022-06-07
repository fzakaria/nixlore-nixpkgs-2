From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coc-nvim: Unknown function `coc:float#createNotification`
Date: Tue, 07 Jun 2022 16:56:07 +0000
Message-ID: <176753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176753
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. In your `configuration.nix`, using 22.05, enable `neovim` as follows:
```nix
{
    programs.neovim = {
        enable = true;
        withNodeJs = true;
        configure.packages.myVimPackages.start = with pkgs.vimPlugins; [ coc-nvim ];
    };
}
```

### Build log
```
building '/nix/store/ajzf0zdmsyb49r8d2l1zb934jwf9nys0-neovim-0.7.0.drv'...
Generating remote plugin manifest
Error detected while processing function coc#rpc#start_server[13]..coc#util#get_data_home:
line   15:
E117: Unknown function: coc#float#create_notification
remote/host: generated rplugin manifest: /nix/store/rxgr41adixzjvq3730xv7814i2s8a7n9-neovim-0.7.0/rplugin.vim
Generating rplugin.vim failed!
error: builder for '/nix/store/ajzf0zdmsyb49r8d2l1zb934jwf9nys0-neovim-0.7.0.drv' failed with exit code 1
```

### Additional context
The problem was not present in 21.11.

### Notify maintainers
@manveru @rvolosatovs @ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.583.ca2629644d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176753
