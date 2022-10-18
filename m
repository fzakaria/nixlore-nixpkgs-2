From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam error: bwrap: Can't chdir to /home/<username>: No such file or directory
Date: Tue, 18 Oct 2022 00:44:16 +0000
Message-ID: <196506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196506
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On a new install of of nixos unstable, with the recommended Steam config, the bwrap script is unable to launch steam, with an error that looks like it's related to user namespaces

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nixos
2. Use the #beast flake from : https://github.com/dmayle/nix-config
3. Try to launch steam from the command line

### Expected behavior
I expect steam to launch

### Screenshots
```
[douglas@beast:~]$ steam
bwrap: Can't chdir to /home/douglas: No such file or directory
```

### Additional context
The config is pretty basic, as I'm just starting to get my machine setup.  I've tried it with a new user account on the nixos machine to ensure that there is nothing in my user environment that is polluting the test.

### Notify maintainers
@jonringer @jagajaga 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[douglas@beast:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/bzkj7bl9ii8zxsf8n08ra5vrqa4zja62-nix-info
copying path '/nix/store/bzkj7bl9ii8zxsf8n08ra5vrqa4zja62-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.11 (Raccoon), 22.11.20221017.d0f9857`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196506
