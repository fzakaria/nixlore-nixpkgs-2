From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dduper build of btrfs-progs-5.18 fails rejected patch
Date: Wed, 01 Jun 2022 10:39:12 +0000
Message-ID: <175730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175730
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I try to run dduper the build fails while patching the source code of btrfs-progs-5.18 (the patch is needed for dduper to work).

### Steps To Reproduce
nix run nixpkgs#dduper

### Expected behavior
dduper should build without errors.

### Screenshots
```
error: builder for '/nix/store/xkqjjsx1bxgcbpxjgxva4vqjij40xfkl-btrfs-progs-5.18.drv' failed with exit code 1;
       last 10 log lines:
       > patching sources
       > applying patch /nix/store/gjhhppksyzqmkdk3x2qc9ymrg6z50izs-0001-Print-csum-for-a-given-file-on-stdout.patch
       > patching file Makefile
       > Hunk #1 FAILED at 157.
       > 1 out of 1 hunk FAILED -- saving rejects to file Makefile.rej
       > patching file cmds/commands.h
       > Hunk #1 succeeded at 139 with fuzz 2 (offset -1 lines).
       > patching file cmds/inspect.c
       > Hunk #1 succeeded at 695 (offset -1 lines).
       > patching file cmds/inspect-dump-csum.c
       For full logs, run 'nix log /nix/store/xkqjjsx1bxgcbpxjgxva4vqjij40xfkl-btrfs-progs-5.18.drv'.
error: 1 dependencies of derivation '/nix/store/ka51yzppk64c5rh2wdl4dcc1wg56bsv8-dduper-0.04.drv' failed to build
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.342.a634c8f6c1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(elia): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175730
