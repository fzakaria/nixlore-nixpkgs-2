From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: State in /var/cache/cups breaks printer functionality after system upgrade
Date: Mon, 30 Nov 2020 18:43:58 +0000
Message-ID: <105475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105475
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I use a Samsung printer and for printing i configured my system by including this module content:

```nix
{ pkgs, ... }: {
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      samsungUnifiedLinuxDriver
      splix
    ];
  };
}
```

This used to work completely fine. After a system upgrade that changed the path of `samsungUnifiedLinuxDriver`  + nix-store-garbage-collect, CUPS emitted the following error message:

```
Nov 30 19:08:29 hostname cupsd[9082]: Started filter /nix/store/1gcsndi60lxys674cllqv3lb0nhmn9y0-cups-progs/lib/cups/filter/pdftopdf (PID 9134)
Nov 30 19:08:29 hostname cupsd[9082]: Started filter /nix/store/1gcsndi60lxys674cllqv3lb0nhmn9y0-cups-progs/lib/cups/filter/gstoraster (PID 9135)
Nov 30 19:08:29 hostname cupsd[9082]: Samsung_M2020_Series: File "/nix/store/k63wsqqakdvs6rbik8kzmcxni44vlapf-samsung-UnifiedLinuxDriver-4.01.17/lib/cups/filter/rastertospl" not available: No such file or directory
```

Running CUPS with debug log level, i found out that it sources the content of `/var/cache/cups/...` and also found this old `rastertospl` path there.
I fixed my problem by deleting the whole `/var/cache/cups` folder and then restarting CUPS.

**Expected behavior**

I would expect the CUPS pre-exec script to clean up the folder `/var/cache/cups` at every service start or maintain it somehow so it contains only valid paths.

**Notify maintainers**

@matthewbauer (module maintainer)

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.11, NixOS, 20.09.20201129.ae47c79 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201118_79aa7d9`
 - channels(user): `"home-manager-20.09"`
 - channels(root): `"nixos-20.09.2076.ffb3aab257e, nixos-hardware, nixos-unstable-21.03pre253635.2247d824fe0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105475
