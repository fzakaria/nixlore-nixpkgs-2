From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After upgrading to NixOS 20.09, some applications do not start when using linuxPackages_hardened, complaining about chrome-sandbox
Date: Thu, 10 Sep 2020 17:45:43 +0000
Message-ID: <97682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97682
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After upgrading to NixOS 20.09 Alpha using `linuxPackages_hardened`, `chromium`, `skypeforlinux`, `element-desktop`, `Discord`, `geogebra` do not start and produce the message:
> The SUID sandbox helper binary was found, but is not configured correctly.

For example:
```console
$ element-desktop
[7118:0910/194017.479748:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/vxm05gk1ri7rnfhlx9l20506aa3x7fpm-electron-9.0.2/lib/electron/chrome-sandbox is owned by root and has mode 4755.
fish: “element-desktop” terminated by signal SIGTRAP (Trace or breakpoint trap)
```
The problem happens when using
```nix
{ #...
  boot.kernelPackages = pkgs.linuxPackages_hardened; 
}
```
There is no problem when using
```nix
{ #...
  boot.kernelPackages = pkgs.linuxPackages_5_4; 
}
```
**To Reproduce**

Steps to reproduce the behavior:
1. In `/etc/nixos/configuration.nix` set
    ```nix
    { #...
      boot.kernelPackages = pkgs.linuxPackages_hardened; 
    }
    ```
    and rebuild the system.
2. Install `chromium` or `skypeforlinux`, or `element-desktop`, or `Discord`, or `geogebra` into user profile with `nix-env -i`.
3. Try to start one of these applications from terminal.

**Expected behavior**

The application should start normally.

**Additional context**

No problem with `linuxPackages_5_4` instead of `linuxPackages_hardened`.

Possibly related issues:

 * #89599.
 * electron/electron/issues/17972
 * electron-userland/electron-builder/issues/3872

**Notify maintainers**

**Metadata**
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62-hardened, NixOS, 20.09alpha47.c411fe8ae08 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(alexey): `""`
 - channels(root): `"nixos-20.09alpha47.c411fe8ae08"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97682
