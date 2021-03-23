From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firewall service fails to start at boot when docker is enabled
Date: Tue, 23 Mar 2021 17:00:25 +0000
Message-ID: <117380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117380
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Firewall is enabled, but it can't start at boot time, afterwards I can **start** it manually.
```
$ systemctl status firewall
● firewall.service - Firewall
     Loaded: loaded (/nix/store/f4vkvafqx48clcm3rmzg54yy48xcrnlv-unit-firewall.service/firewall.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Tue 2021-03-23 04:02:43 CET; 13h ago
    Process: 799 ExecStart=firewall-start (code=exited, status=4)
   Main PID: 799 (code=exited, status=4)
         IP: 0B in, 0B out
        CPU: 58ms

Mar 23 04:02:41 amdboi systemd[1]: Starting Firewall...
Mar 23 04:02:43 amdboi firewall-start[1657]: Another app is currently holding the xtables lock. Perhaps you want to use the -w option?
Mar 23 04:02:43 amdboi systemd[1]: firewall.service: Main process exited, code=exited, status=4/NOPERMISSION
Mar 23 04:02:43 amdboi systemd[1]: firewall.service: Failed with result 'exit-code'.
Mar 23 04:02:43 amdboi systemd[1]: Failed to start Firewall.

```
I will test stuff and gradually add more info.

**Additional context**
This issue only happens as long as I have `virtualisation.docker.enable = true;` in my config.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/b0v7njdsxpyn91j0hp1kbjw283ma3x2l-nix-info
copying path '/nix/store/b0v7njdsxpyn91j0hp1kbjw283ma3x2l-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.7, NixOS, 21.05.20210319.f5e8bdd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210317_8a5203d`
 - channels(kazimazi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.networking.firewall virtualisation.docker
```
Edit 1: added context about docker.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117380
