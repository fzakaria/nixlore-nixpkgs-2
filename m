From: "danielphan2003" <danielphan2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spice: usb redirection fails with setcap
Date: Wed, 27 Jul 2022 17:57:43 +0000
Message-ID: <183123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183123
X-GitHub-Login: danielphan2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I get setcap failure on activation after enabling `virtualisation.spiceUSBRedirection.enable`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `virtualisation.spiceUSBRedirection.enable`
2. Rebuild the config

### Expected behavior
System activation works without returning any errors.

### Additional context
Add this to debug:
```
system.activationScripts.wrappers.text = lib.mkBefore ''
  set -x
'';
```
After activation, setcap throws:
```
+ /nix/store/1ypys581n5xa085sbgkakrg6rmfwx13z-libcap-2.63/bin/setcap cap_setpcap,cap_fowner+ep,cap_fowner+ep /run/wrappers/wrappers.68YuUxkKuh/spice-client-glib-usb-acl-helper
fatal error: Invalid argument
usage: setcap [-h] [-q] [-v] [-n <rootid>] (-r|-|<caps>) <filename> [ ... (-r|-|<capsN>) <filenameN> ]

 Note <filename> must be a regular (non-symlink) file.
 -r          remove capability from file
 -           read capability text from stdin
 <capsN>     cap_from_text(3) formatted file capability
 [ Note: capsh --suggest="something..." might help you pick. ]
 -h          this message and exit status 0
 -q          quietly
 -v          validate supplied capability matches file
 -n <rootid> write a user namespace (!= 0) limited capability
 --license   display the license info
```
### Notify maintainers

@lheckemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.10-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220720.be52021`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos-21.11pre295280.fa0326ce523"`
 - channels(danie): `"home-manager"`
 - nixpkgs: `/nix/store/j11rn43ajj5510g53hs6fgch1675vs77-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183123
