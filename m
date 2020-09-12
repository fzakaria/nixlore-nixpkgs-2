From: "gemone" <gemone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: the config environment.gnome3.excludePackages = [ 'pkgs.gnome3.geary ' ] can not work
Date: Sat, 12 Sep 2020 09:02:30 +0000
Message-ID: <97829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97829
X-GitHub-Login: gemone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When use the config `environment.gnome3.excludePackages = [ 'pkgs.gnome3.geary ' ]`, the program `geary` still exists in the system.

**Notify maintainers**

@jtojnar @Infinisil Sorry to disturb.

**Additional context**

Just use:
```nix
   environment.gnome3 = {  
       excludePackages = [ 
           pkgs.epiphany 
           pkgs.gnome3.geary 
           pkgs.gnome3.gnome-maps 
           pkgs.gnome3.gnome-software 
       ]; 
   };
```
BUT it can not delete the package `geary`.

If I use `programs.geary.enable = false;`, the package `geary` will be delete. I check my config, and I did not find which add the `geary`. *Is the Command Conflict?*

**Metadata**

Maintainer information:
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62, NixOS, 20.03.2913.4bd1938e03e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97829
