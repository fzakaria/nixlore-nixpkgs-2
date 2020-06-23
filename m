From: "yugawara" <yugawara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSH won't work after sleep by inactivity in GNOME sessions
Date: Tue, 23 Jun 2020 11:59:47 +0000
Message-ID: <91351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91351
X-GitHub-Login: yugawara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
SSH service on my NixOS 20.03 keeps working fine, after I invoke **wake-on-lan** (sending magic packets from a smart phone), following the **pm-suspend** command on NixOS.

However, it stops working properly if 20 minutes of inactivity in GNOME causes the machine to sleep, instead of the **pm-suspend** command.

By "not working properly", I meant that although **ssh localhost** connects fine from the same server, ssh (internal IP address of the server) will not connect.

**To Reproduce**
As described above

**Expected behavior**
SSH connection to and from the server's internal address should succeed.   (i.e., ssh 192.168.1.5 , if that's the server's address)

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
This is not an immediate problem for me because I have disabled the sleep-following-inactivity feature as below in my /etc/nixos/configuration.nix
```
  systemd.targets.sleep.enable = false;
  systemd.targets.suspend.enable = false;
  systemd.targets.hibernate.enable = false;
  systemd.targets.hybrid-sleep.enable = false;
```
**Notify maintainers**

**Metadata**
```
[yasu@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.06 MiB download, 0.31 MiB unpacked):
  /nix/store/n4qv0ad1rg8rafppb4dh59n080m94bxy-stdenv-linux
  /nix/store/wqfv04xz2rpl2326ijghn1f2qgiyplb4-bash-interactive-4.4-p23-dev
copying path '/nix/store/wqfv04xz2rpl2326ijghn1f2qgiyplb4-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n4qv0ad1rg8rafppb4dh59n080m94bxy-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.46, NixOS, 20.03.2262.2b417708c28 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2262.2b417708c28, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91351
