From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zfs: patch client path used in smb share
Date: Sun, 05 Jul 2020 21:14:01 +0000
Message-ID: <92378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92378
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix zfs smb share integration
```
# zfs-sharesmb.nix

{ pkgs, ... }:

let usersharePath = "/var/lib/samba/usershares";
in {
  services = {
    samba = {
      enable = true;
      extraConfig = ''
        registry shares = yes        
        usershare path = ${usersharePath}
        usershare max shares = 100
        usershare allow guests = yes
        usershare owner only = no
      '';
    };
  };

  systemd.services.samba-smbd.serviceConfig.ExecStartPre =
    "${pkgs.coreutils}/bin/mkdir -m +t -p ${usersharePath}";
}
```
```
# zfs set sharesmb=on tank/smb_share
# smbclient -NL localhost
# net usershare info
```
before:
```
# zfs share tank/smb_share
cannot share tank/smb_share: smb add share failed
```
now works as intended.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92378
base-commit: fb0144b8049cb20ce538a30ffa7df0359798e68e
