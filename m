From: "mbledkowski" <mbledkowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nmap: script-updatedb crashes
Date: Wed, 12 Apr 2023 16:26:04 +0000
Message-ID: <225910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225910
X-GitHub-Login: mbledkowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching `nmap --script-updatedb` I am getting the following error:
```console
Starting Nmap 7.93 ( https://nmap.org ) at 2023-04-12 18:19 CEST
NSE: Updating rule database.
NSE: failed to initialize the script engine:
...i13yivigq7v21cv-nmap-7.93/bin/../share/nmap/nse_main.lua:1319: /nix/store/swcnaq72d664zs111i13yivigq7v21cv-nmap-7.93/bin/../share/nmap/scripts/script.db: Read-only file system
stack traceback:
        [C]: in function 'assert'
        ...i13yivigq7v21cv-nmap-7.93/bin/../share/nmap/nse_main.lua:1319: in main chunk
        [C]: in ?

QUITTING!
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nmap on NixOS
2. Run `nmap --script-updatedb`

### Expected behavior
Command runs properly.

### Notify maintainers
@thoughtpolice
@fpletz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.6-zen1, NixOS, 23.05 (Stoat), 23.05pre472387.3fb8eedc450`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(mble): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225910
