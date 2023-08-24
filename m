From: "iivvaannxx" <iivvaannxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `error: executing 'git': No such file or directory` when executing `nixos-rebuild switch` with `doas`
Date: Thu, 24 Aug 2023 22:28:25 +0000
Message-ID: <251254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251254
X-GitHub-Login: iivvaannxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
So I just rewrote my NixOS system flake and I decided to give a try to `doas` instead of `sudo`. I enabled it in the configuration with the following values.

```nix

  security.doas.enable = true;
  security.doas.extraRules = [
  
    { users = [ "iivvaannxx" ]; keepEnv = true; }
  ];
```

But whenever I try to rebuild the system with `doas nixos-rebuild switch --flake .#desktop` I get the following error: 

```
error: getting the HEAD of the Git tree '/home/iivvaannxx/.nixos-config' failed with exit code 1:
       error: executing 'git': No such file or directory
```

And this doesn't happen with sudo. At first I thought that the option keepEnv would fix it as it seemed a problem with the `$PATH` environment variable, but it did not fix it. Here are the values for the environment variable `$PATH` (got from `env | grep "PATH")`:

With `doas`:
```
$PATH=/bin:/sbin:/usr/bin:/usr/sbin:/run/wrappers/bin:/run/current-system/sw/bin:/run/current-system/sw/sbin:/usr/local/bin:/usr/local/sbin
```

Without `doas`:
```
$PATH=/nix/store/dfkvqi6182s94jdf123z3rqn0i84mr1c-git-2.41.0/bin:/nix/store/plhal7yavzpaqwy7lr4fk90sx2mrwksk-glib-2.76.2-bin/bin:/run/wrappers/bin:/home/iivvaannxx/.nix-profile/bin:/etc/profiles/per-user/iivvaannxx/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
```
What confuses me more is that if I `doas echo $PATH`  directly then it's correct the `$PATH` is the same. I am probably missing something somewhere in the documentation, but I couldn't find anything similar.

### Steps To Reproduce
I just pushed the flake into [this repository](https://github.com/iivvaannxx/nixos-config) and then I noticed the bug, so:

Steps to reproduce the behavior:
1. Clone the repository
2. Try to build the flake (there's only one host at the moment named `desktop`) with `sudo nixos-rebuild switch --flake .#desktop` so it can be built properly. The flake will disable `sudo` and enable `doas`. Then try to rebuild with `doas` instead.
3. It should prompt the same error.

### Expected behavior
It should detect git is installed and build normally.

### Additional context
`git` is installed through the configuration of my main user `iivvaannxx` which uses `home-manager`. The configuration is in the file `hosts/desktop/users/iivvaannxx/home.nix`. HM is installed as a module. To be able to build what I am doing is change the `.git` folder name for a moment, build and then rename it back.

### Notify maintainers
@cole-h 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.05 (Stoat), 23.05.20230813.720e61e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251254
