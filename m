From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos 22.11: programs.bash.promptInit broken?
Date: Mon, 13 Mar 2023 12:58:56 +0000
Message-ID: <220984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220984
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Cant define own shell promt (programs.bash.promptInit).

I do this in configuration.nix - this worked fine since 17.09:
```
programs.bash.promptInit=''
if [ "$TERM" != "dumb" ] || [ -n "$INSIDE_EMACS" ]; then
 PROMPT_COLOR="1;31m"
 ((UID)) && PROMPT_COLOR="1;32m"
 PS1="\[\e[$PROMPT_COLOR\]\u\[\e[m\]\[\e[1;33m\]@\[\e[m\]\[\e[1;34m\]\h\[\e[m\] \[\e[1;32m\]>\[\e[m\] "
 if test "$TERM" = "xterm"; then
  PS1="\[\033]2;\h:\u:\w\007\]$PS1"
 fi
fi
'';
```

Even if just copy the stock value of promptInit, I get this:
```
bash-5.1# nixos-rebuild -Q switch
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for cx405...
/etc/bashrc: line 77: syntax error near unexpected token `fi'
/etc/bashrc: line 77: `fi'
setting up tmpfiles
bash-5.1# 
```
notice "line 77" in /etc/bashrc.  Notice broken promt.

This contains definition block [created from this module](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/nixos/modules/programs/bash/bash.nix), that runs if PS1 is defined.

PS1 is broken:
```
bash-5.1# echo $PS1
\s-\v\$
```
If I don't touch "programs.bash.promptInit=" in configuration. nix, all is fine.

The only non-standard thing I do in "configuration.nix" is having /var in tmpfs, but /var/tmp is on disk. 
Is this because of that?

I read from FHS documentation that it is fine for /var to be discardable. I do it to reduce nvme wear - the journald and coredump are tuned to write into memory and then into tmpfs. 

From configuration.nix (its pretty static):

```
users.defaultUserShell=pkgs.bash;
users.mutableUsers=false;
users.users.cx405.isNormalUser=true;
users.users.cx405.extraGroups=["cdrom" "audio" "networkmanager" "wheel" "lp" "scanner" "video"];
users.users.cx405.uid=1000;
users.users.cx405.initialPassword="123123";

## -- journal
boot.kernel.sysctl."fs.suid_dumpable"=0; #disable setupuid coredumps(can ignore coredump)

services.journald.extraConfig=''
Storage=auto
SystemMaxUse=64M
SystemKeepFree=16M
RuntimeMaxUse=64M
RuntimeKeepFree=16M
SyncIntervalSec=1800
MaxLevelStore=3
MaxLevelSyslog=3
MaxLevelKMsg=3
MaxLevelConsole=3
MaxLevelWall=3
RateLimitInterval=30s
RateLimitBurst=1500
'';

systemd.coredump.extraConfig=''
Storage=none
ProcessSizeMax=0
'';

## -- filesystems
fileSystems."/boot/efi".label="BOOT";
fileSystems."/boot/efi".fsType="vfat";

fileSystems."/".label="ROOT";
fileSystems."/".fsType="btrfs";
fileSystems."/".options=["subvol=sv_tgr_nix_root" "compress=zstd" "discard=async" "max_inline=3840" "commit=180" "noatime" "noautodefrag"];

fileSystems."/home".label="ROOT";
fileSystems."/home".fsType="btrfs";
fileSystems."/home".options=["subvol=sv_tgr_nix_home""compress=zstd" "discard=async" "max_inline=3840" "commit=180" "noatime" "noautodefrag"];

fileSystems."/var".device="tmpfs";
fileSystems."/var".fsType="tmpfs";
fileSystems."/var".options=["x-mount.mkdir=0755" "mode=0755" "size=4G"];

fileSystems."/var/tmp".label="ROOT";
fileSystems."/var/tmp".fsType="btrfs";
fileSystems."/var/tmp".options=["X-mount.mkdir=0755" "subvol=sv_tgr_nix_vartmp" "compress=zstd" "discard=async" "max_inline=3840" "commit=180" "noatime" "noautodefrag"];
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.04 MiB unpacked):
  /nix/store/vy1gljyx0hx57bjnsyj05g3xw1bm2v6m-stdenv-linux
copying path '/nix/store/vy1gljyx0hx57bjnsyj05g3xw1bm2v6m-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-lqx1, NixOS, 22.11 (Raccoon), 22.11.3042.5eb98948b66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220984
