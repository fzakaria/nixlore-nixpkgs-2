From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pam_mount: allow_discard not working
Date: Tue, 09 May 2023 18:14:40 +0000
Message-ID: <230920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230920
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems like the `allow_discard` option for crypt devices is not working properly. This prohibits users users from manually trimming encrypted ssds mounted via `pam_mount`.

Maybe this is due to `%(OPTIONS)` missing from [the config](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/pam_mount.nix) in the `cryptmount` tag, although I am not quite sure..

### Steps To Reproduce
I used the following in [my NixOS config](https://github.com/jzbor/nixos-config):
```nix
  # Automount encrypted drives on login
  security.pam.mount = {
    enable = true;
    extraVolumes = [
      "<volume user=\"jzbor\" fstype=\"crypt\" path=\"/dev/disk/by-label/crypt0-home\" mountpoint=\"~\" options=\"crypto_name=crypt0,allow_discard,fstype=ext4\"/>"
      # extra drive on desktop-i5
      "<volume user=\"jzbor\" fstype=\"crypt\" path=\"/dev/disk/by-uuid/2fb1ab80-c89e-419a-96f3-ec89edbd4f16\" mountpoint=\"~/.bigdata\" options=\"crypto_name=crypt1,allow_discard,fstype=ext4\"/>"
    ];
    createMountPoints = true;

    # Kill remaining processes after final logout
    #logoutTerm = true;
    #logoutWait = 0;  # seconds
  };
```
### Expected behavior
If I run fstrim manually I would expect the device to perform the expected trim. Instead I get the following error message:
```
[jzbor@desktop-i5] ~ doas fstrim -v /home/jzbor
fstrim: /home/jzbor: the discard operation is not supported
```
The `mount` command also does not show anything special, although I am not sure if it should:
```
[jzbor@desktop-i5] ~ mount | grep /home                                                        
/dev/mapper/_dev_nvme0n1p3 on /home/jzbor type ext4 (rw,relatime,helper=crypt)
```
### Notify maintainers
@NetaliDev

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.0, NixOS, 23.05 (Stoat), 23.05.20230502.44f30ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/etc/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230920
