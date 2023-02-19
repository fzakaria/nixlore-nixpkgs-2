From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd Stage 1 ISO Boot
Date: Sun, 19 Feb 2023 15:57:16 +0000
Message-ID: <217173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217173
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We do not yet support ISO boot for systemd-initrd because we currently set `root=LABEL=[label]` for the installer ISO but we really should be setting `root=live:CDLABEL=[label]` or something like that, on par with other distros and what systemd expects

We'll probably only want this to generate differently for the installer ISO with `boot.initrd.systemd.enable` on so that the old `stage-1-init.sh` script will not have to be changed. We also will need special handling to get the `/iso` mount to come from that cmdline rather than `/dev/root` (which is something specific to `stage-1-init.sh`)

### Steps to reproduce

Try to build the installer ISO with `boot.initrd.systemd.enable` on and boot it

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 23.05 (Stoat), 23.05.20230217.e6ade07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/store/84yx0jz81cwfz4nmrvjplq65xgam8grn-source`
```

cc: @NixOS/systemd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217173
