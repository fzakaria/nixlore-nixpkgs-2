From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild boot` not working in an `lxd` container
Date: Fri, 28 Apr 2023 17:59:43 +0000
Message-ID: <228764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228764
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

consider the following `/etc/nixos/configuration.nix` **which is running inside of a `lxd` container:**
```console
[root@nixos:~]# cat /etc/nixos/configuration.nix
{ modulesPath, ... }:
{
  imports = [
    "${modulesPath}/virtualisation/lxc-container.nix"
  ];
}
```
and the corresponding system profile:
```console
[root@nixos:~]# ls -l /nix/var/nix/profiles/
total 3
drwxr-xr-x 3 root root  3 Nov 29 13:45 per-user
lrwxrwxrwx 1 root root 14 Apr 28 17:40 system -> system-23-link
lrwxrwxrwx 1 root root 85 Apr 28 17:38 system-23-link -> /nix/store/18y7msl6iwdzr28bbpmjqh7ajd0ygjc5-nixos-system-nixos-22.11.3940.15b75800dce
```
the **original** `configuration.nix` produces a store path of `18y7msl6iwdzr28bbpmjqh7ajd0ygjc5`

---

now let's modify `configuration.nix` to add a simple file to `/etc`:
```console
[root@nixos:~]# cat /etc/nixos/configuration.nix 
{ modulesPath, ... }:
{
  imports = [
    "${modulesPath}/virtualisation/lxc-container.nix"
  ];

  environment.etc.foo.text = "this exists";  
}
```
instead of immediately `switch`ing to this **new** configuration, let's set it to activate on `boot`:
```console
[root@nixos:~]# nixos-rebuild boot
building Nix...
building the system configuration...
...
building '/nix/store/0fg3jhxidv9j2rc6xjv13a06sajbra6g-nixos-system-nixos-22.11.3940.15b75800dce.drv'...
```
looking at the system profile it looks like everything is in order here... the `system` symlink has been switched appropriately:
```console
[root@nixos:~]# ls -l /nix/var/nix/profiles/
total 4
drwxr-xr-x 3 root root  3 Nov 29 13:45 per-user
lrwxrwxrwx 1 root root 14 Apr 28 17:42 system -> system-24-link
lrwxrwxrwx 1 root root 85 Apr 28 17:38 system-23-link -> /nix/store/18y7msl6iwdzr28bbpmjqh7ajd0ygjc5-nixos-system-nixos-22.11.3940.15b75800dce
lrwxrwxrwx 1 root root 85 Apr 28 17:42 system-24-link -> /nix/store/b9i8zzyyvqsnqsy22mqcg01ych10cf4h-nixos-system-nixos-22.11.3940.15b75800dce
```
the **new** `configuration.nix` produces a store path of `b9i8zzyyvqsnqsy22mqcg01ych10cf4h`

let's `reboot`, `activate` the new profile, and look at the file we added to `/etc`:
```console
[root@nixos:~]# reboot

...

[root@nixos:~]# cat /etc/foo
cat: /etc/foo: No such file or directory
```
:thinking:

what happened? what does our system profile say?
```console
[root@nixos:~]# ls -l /nix/var/nix/profiles/
total 5
drwxr-xr-x 3 root root  3 Nov 29 13:45 per-user
lrwxrwxrwx 1 root root 14 Apr 28 17:43 system -> system-25-link
lrwxrwxrwx 1 root root 85 Apr 28 17:38 system-23-link -> /nix/store/18y7msl6iwdzr28bbpmjqh7ajd0ygjc5-nixos-system-nixos-22.11.3940.15b75800dce
lrwxrwxrwx 1 root root 85 Apr 28 17:42 system-24-link -> /nix/store/b9i8zzyyvqsnqsy22mqcg01ych10cf4h-nixos-system-nixos-22.11.3940.15b75800dce
lrwxrwxrwx 1 root root 85 Apr 28 17:43 system-25-link -> /nix/store/18y7msl6iwdzr28bbpmjqh7ajd0ygjc5-nixos-system-nixos-22.11.3940.15b75800dce
```
:exploding_head:

somehow an additional system generation, the **old** system generation, was created, symlinked, and activated!

**additionally worth noting is that `nixos-rebuild switch` + `reboot` works absolutely fine**

at this point i'm completely lost :man_shrugging:

any help? :bowing_man:

### Notify maintainers

... maybe @cdepillabout has run into this before and has some insight because he seems to know what he is doing with `NixOS` running on `lxd`? or at least he can confirm whether he has this issue as well? :heart:

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@nixos:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.104, NixOS, 22.11 (Raccoon), 22.11.3940.15b75800dce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11.3940.15b75800dce"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228764
