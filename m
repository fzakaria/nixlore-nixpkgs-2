From: "barryfm" <barryfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gawk-with-extensions fails on unstable due to haru plugin
Date: Tue, 13 Sep 2022 14:14:48 +0000
Message-ID: <191072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191072
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-build  '<nixpkgs>' -A gawk-with-extensions

### Build log
[gist of log](https://gist.github.com/barryfm/bb5b66b266d3f550de29c34a9d7bf362)

### Additional context
Still fails when I used `libharu-2.4.2`

My current workaround is removing haru from gawkextlib with:
```
packageOverrides = pkgs: {
      gawk-with-extensions = pkgs.gawk-with-extensions.override {
        extensions = with pkgs.gawkextlib;
          lib.subtractLists [ haru ] full;
      };
};
```
### Notify maintainers

@tomberek

### Metadata
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.64, NixOS, 22.11 (Raccoon), 22.11pre407906.c97e777ff06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(barry): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191072
