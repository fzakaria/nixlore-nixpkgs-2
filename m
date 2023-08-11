From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve error handling for nixos-rebuild
Date: Fri, 11 Aug 2023 19:07:12 +0000
Message-ID: <248572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248572
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the command `nixos-rebuild switch -I key=value`, invalid keys don't throw an error and get ignored.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nixos-rebuild switch -I NonExistentKey=something`
2. Watch it output the same text as the output of `nixos-rebuild switch` instead of giving an error.

### Expected behavior
It should give the user an error instead of ignoring it.

### Additional context
I've ran the command `sudo nixos-rebuild switch -I config=/path/to/my/configuration.nix` and it ran successfully, I even checked the exit code which is 0 but it generated a configuration I had weeks ago in /etc/nixos (initially I used that config but I soon copied my config to a folder in home). Took me a while to figure out that it should be **nixos-config** and not **config**. I assumed this command did what I intended it to do, since I've got no errors and it was building the configuration.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/94x80fp2gyj14l6w4b8yn7kkgshifh2a-nix-info
copying path '/nix/store/94x80fp2gyj14l6w4b8yn7kkgshifh2a-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.11 (Tapir), 23.11pre505080.6cee3b58930`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(gep): `"nixpkgs"`
 - nixpkgs: `/home/gep/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248572
