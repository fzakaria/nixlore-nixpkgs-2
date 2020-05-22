From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Many systemd units are not-found after fresh install
Date: Fri, 22 May 2020 10:06:14 +0000
Message-ID: <88597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88597
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Many systemd units are not-found after a fresh install.

**To Reproduce**
1. Install NixOS from a recent [ISO](https://channels.nixos.org/nixos-20.03/latest-nixos-minimal-x86_64-linux.iso)
2. Run `systemctl list-units --state not-found`

**Expected behavior**
A fresh and clean install should not have not-found units.

**Additional context**

In my case (no graphical user interface), here is what I see:
```
# systemctl list-units --state not-found
  UNIT                              LOAD      ACTIVE   SUB  DESCRIPTION                      
● proc-sys-fs-binfmt_misc.automount not-found inactive dead proc-sys-fs-binfmt_misc.automount
● proc-sys-fs-binfmt_misc.mount     not-found inactive dead proc-sys-fs-binfmt_misc.mount    
● tmp.mount                         not-found inactive dead tmp.mount                        
● auditd.service                    not-found inactive dead auditd.service                   
● display-manager.service           not-found inactive dead display-manager.service          
● dracut-mount.service              not-found inactive dead dracut-mount.service             
● nfs-kernel-server.service         not-found inactive dead nfs-kernel-server.service        
● nfs-server.service                not-found inactive dead nfs-server.service               
● plymouth-quit-wait.service        not-found inactive dead plymouth-quit-wait.service       
● plymouth-start.service            not-found inactive dead plymouth-start.service           
● rpc-statd-notify.service          not-found inactive dead rpc-statd-notify.service         
● smb.service                       not-found inactive dead smb.service                      
● syslog.service                    not-found inactive dead syslog.service                   
● systemd-hwdb-update.service       not-found inactive dead systemd-hwdb-update.service      
● systemd-quotacheck.service        not-found inactive dead systemd-quotacheck.service       
● systemd-sysusers.service          not-found inactive dead systemd-sysusers.service         
● cryptsetup.target                 not-found inactive dead cryptsetup.target                
● initrd-switch-root.target         not-found inactive dead initrd-switch-root.target        
● time-set.target                   not-found inactive dead time-set.target                  

LOAD   = Reflects whether the unit definition was properly loaded.
ACTIVE = The high-level unit activation state, i.e. generalization of SUB.
SUB    = The low-level unit activation state, values depend on unit type.

19 loaded units listed.
```

- [x] `proc-sys-fs-binfmt_misc.automount`: dedicated issue #87687, fixed in #87742
- [x] `proc-sys-fs-binfmt_misc.mount`: dedicated issue #87687, fixed in #87742
- [x] `tmp.mount`, referred to by `basic.target`, dedicated issue #90188, no fix
- [ ] `auditd.service`, referred to by `systemd-update-utmp.service`
- [ ] `display-manager.service`, referred to by `systemd-vconsole-setup.service`
- [ ] `dracut-mount.service`, referred to by `zfs-import.target`
- [ ] `nfs-kernel-server.service`, referred to by `zfs-share.service`
- [ ] `nfs-server.service`, referred to by `zfs-share.service`
- [ ] `plymouth-quit-wait.service`, referred to by `getty@tty1.service`
- [ ] `plymouth-start.service`, referred to by `rescue.service`, `systemd-ask-password-console.path` and `systemd-ask-password-console.service`
- [ ] `rpc-statd-notify.service`, referred to by `zfs-share.service`
- [ ] `smb.service`, referred to by `zfs-share.service`
- [ ] `syslog.service`, referred to by `syslog.socket`
- [ ] `systemd-hwdb-update.service`, referred to by `systemd-udevd.service`
- [ ] `systemd-quotacheck.service`, referred to by `systemd-fsck@dev-disk-by\x2duuid-A147\x2d9B2D.service`
- [ ] `systemd-sysusers.service`, referred to by `systemd-timesyncd.service`, `systemd-tmpfiles-setup-dev.service`, `systemd-tmpfiles-setup.service` and `systemd-udevd.service`
- [ ] `cryptsetup.target`, referred to by `systemd-ask-password-console.path` and `systemd-ask-password-wall.path`
- [ ] `initrd-switch-root.target`, referred to by `systemd-vconsole-setup.service`
- [ ] `time-set.target`, referred to by `systemd-timesyncd.service`, `time-sync.target` and  `systemd-tmpfiles-clean.service`

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.03.1943.de493bd7492 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88597
