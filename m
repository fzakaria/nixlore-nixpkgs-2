From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mercurial: patches give a HTTP 404 response
Date: Sat, 19 Jun 2021 09:06:33 +0000
Message-ID: <127452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127452
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The current [derivation for mercurial](https://github.com/NixOS/nixpkgs/blob/353c081de2fc7193afb9cc176e3e36b66400e93a/pkgs/applications/version-management/mercurial/default.nix#L20-L31) downloads 2 patches, both of them 404.

I realized this when I tried to build my system from scratch without substitors.

**To Reproduce**

1. Have a system that somehow depends on mercurial (not exactly sure if this is reproducible with just `nix-build mercurial` or similar, this was also on a content addressed machine, and reproducing the issue in a more isolated way would require another toolchain bootstrap which takes several days)
2. rebuild the system from scratch using `--option substituters ''`
3. Wait 
4. Eventually see errors like this:
   ```
   sudo nixos-rebuild switch -L --flake . --fallback --max-jobs 1 --cores 1 --keep-going
   [sudo] password for nmelzer: 
   building the system configuration...
   D10638.diff> trying https://phab.mercurial-scm.org/file/data/oymk4awh2dd7q6cwjbzu/PHID-FILE-bfcr7qrp5spg42wspxpd/D10638.diff
   D10638.diff>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
   D10638.diff>                                  Dload  Upload   Total   Spent    Left  Speed
   D10638.diff>   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
   D10638.diff> curl: (22) The requested URL returned error: 404
   D10638.diff> error: cannot download D10638.diff from any mirror
   error: builder for '/nix/store/micicvl7b56bv8cmhjmblyii6i5vkk8x-D10638.diff.drv' failed with exit code 1
   D10639.diff> trying https://phab.mercurial-scm.org/file/data/re4uqdhtknjiacx2ogwu/PHID-FILE-4m26id65dno5gzix2ngh/D10639.diff
   D10639.diff>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
   D10639.diff>                                  Dload  Upload   Total   Spent    Left  Speed
   D10639.diff>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
   D10639.diff> curl: (22) The requested URL returned error: 404
   D10639.diff> error: cannot download D10639.diff from any mirror
   error: builder for '/nix/store/y7xg9i2bwi8k00glwbrarin1kr1wwx1f-D10639.diff.drv' failed with exit code 1
   ```

**Expected behavior**

mercurial builds without errors

**Screenshots**

See log output from reproduction. Also `curl`ing the URLs as in the derivation linked in the description result in 404.

**Additional context**

The exact commit the system was build from is nixos/nixpkgs/fa0326ce5233f7d592271df52c9d0812bec47b84, though as the same path URLs are used in nixos/nixpkgs/master, this is probably only partially relevant.

**Notify maintainers**

\cc @edolstra @lukegb

**Metadata**

nix shell nixpkgs#nix-info --option trusted-substituters https://cache.nixos.org -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.122, NixOS, 21.11.20210613.fa0326c (Porcupine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210615_e6150de`
 - channels(nmelzer): `"home-manager, nixpkgs-20.09pre225970.726cbe0d405"`
 - nixpkgs: `/home/nmelzer/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- mercurial
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127452
