From: "thinkrapido" <thinkrapido@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: any nix command can't resolve link chains
Date: Wed, 07 Jun 2023 15:06:34 +0000
Message-ID: <236469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236469
X-GitHub-Login: thinkrapido
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading nix channels
any nix command doesn't work, because I have a custome config file structure
with symbolic links in it
```console
~/M/config (main)> tree -d                                                                                                                                                                                                                                                                                                                                                                                           (base) 
.
├── bin
├── config
├── dotconfigs
│   ├── all
│   │   ├── home-manager
│   │   ├── mc
│   │   ├── nitrogen
│   │   ├── nix
│   │   ├── nixpkgs
│   │   ├── nvim
│   │   │   ├── after
│   │   │   │   └── plugin
│   │   │   └── lua
│   │   │       └── romeo
│   │   ├── obsidian
│   │   │   ├── blob_storage
│   │   │   │   └── ea9df975-1f95-4d5f-8975-e41a00f3d859
│   │   │   ├── Cache
│   │   │   │   └── Cache_Data
│   │   │   │       └── index-dir
│   │   │   ├── Code Cache
│   │   │   │   ├── js
│   │   │   │   │   └── index-dir
│   │   │   │   └── wasm
│   │   │   │       └── index-dir
│   │   │   ├── Crashpad
│   │   │   ├── databases
│   │   │   ├── DawnCache
│   │   │   ├── Dictionaries
│   │   │   ├── GPUCache
│   │   │   ├── IndexedDB
│   │   │   │   └── app_obsidian.md_0.indexeddb.leveldb
│   │   │   ├── Local Storage
│   │   │   │   └── leveldb
│   │   │   ├── Session Storage
│   │   │   └── WebStorage
│   │   └── zellij
│   └── combo-base
│       ├── home-manager -> ../all/home-manager
│       ├── mc -> ../all/mc
│       ├── nitrogen -> ../all/nitrogen
│       ├── nix -> ../all/nix
│       ├── nixpkgs -> ../all/nixpkgs
│       ├── nvim -> ../all/nvim
│       ├── obsidian -> ../all/obsidian
│       └── zellij -> ../all/zellij
├── nixos
│   └── desktop-manager
└── wallpapers
```
I have a script
```fish
 ~/M/config (main)> cat dotconfig.fish                                                                                                                                                                                                                                                                                                                                                                                (base) 
#!/usr/bin/env fish

set config_folder  ~/.config/
set archive_folder ~/Mothership/config/dotconfigs/combo-$argv[1]

find $config_folder -xtype l -delete
for f in (find $archive_folder -maxdepth 1 -type l | sed '1 d; /.git/ d')
    rm -rf $config_folder/(basename $f) 2> /dev/null
    ln -s $f $config_folder
    echo (basename $f) config linked
end
```
that creates links in the ~/.config folder to combo-base/* files, which in return are symbolic links to the ../all/* folder.

It seems, that following the folder all gets some how followed all along in the nixpkgs languages.
I suppose, that there was a refactoring of the code in nixpkgs, which support this functionality get wrong, so that now this error get carried out.

I am confident, that my script works, because I haven't changed it in a while and as I said, after a recent channel update it is borken now.

I can fix it, if I drop the link ~/.config/nixpkgs and copy manually the whole folder into this position.

### Steps To Reproduce
You can't, or need to hack a bit around.

### Expected behavior
any nix command should work

### Console Output
```console
> nix-env -u                                                                                                                                                                                                                                                                                                                                                                                        (base) 
error:
       … while evaluating a branch condition

         at /nix/store/rlllvv2a3bnvxaj22mzq6wnl70c1iypj-nixpkgs/nixpkgs/pkgs/stdenv/booter.nix:64:9:

           63|       go = pred: n:
           64|         if n == len
             |         ^
           65|         then rnul pred

       … while calling the 'length' builtin

         at /nix/store/rlllvv2a3bnvxaj22mzq6wnl70c1iypj-nixpkgs/nixpkgs/pkgs/stdenv/booter.nix:62:13:

           61|     let
           62|       len = builtins.length list;
             |             ^
           63|       go = pred: n:

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: getting status of '<home>/config/dotconfigs/combo-base/all/nixpkgs/config.nix': No such file or directory
```
<home>/config/dotconfigs/combo-base/all/nixpkgs/config.nix
should be
<home>/config/dotconfigs/combo-base/nixpkgs/config.nix

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0-43-generic, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.0`
 - channels(jbc): `"nixgl, nixpkgs"`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236469
