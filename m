From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox should be upgraded to 6.1.14 to be compatible with kernel 5.8
Date: Sun, 27 Sep 2020 14:43:01 +0000
Message-ID: <98948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98948
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
Compiling virtualbox error with kernel 5.8. This is a [known bug](https://www.virtualbox.org/ticket/19644?cversion=3) for current version 6.1.10.

**To Reproduce**
Steps to reproduce the behavior:
1.  set  `virtualisation.virtualbox.host.enable = true;`
2. run `nixos-rebuild boot`
3. An error appears

**Expected behavior**
A clear and concise description of what you expected to happen.
The `nixos-rebuild boot` should succeed

**Screenshots**
If applicable, add screenshots to help explain your problem.
some relevant lines of the `nixos-rebuild` output:
```
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/r0drv/linux/assert-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/r0drv/powernotification-r0drv.o
In file included from /nix/store/3mxsdizbhzhdjqx7f403pbby9nv48pqi-linux-5.8.11-dev/lib/modules/5.8.11/source/include/asm-generic/percpu.h:7,
                 from /nix/store/3mxsdizbhzhdjqx7f403pbby9nv48pqi-linux-5.8.11-dev/lib/modules/5.8.11/source/arch/x86/include/asm/percpu.h:556,
                 from /nix/store/3mxsdizbhzhdjqx7f403pbby9nv48pqi-linux-5.8.11-dev/lib/modules/5.8.11/source/arch/x86/include/asm/preempt.h:6,
                 from /nix/store/3mxsdizbhzhdjqx7f403pbby9nv48pqi-linux-5.8.11-dev/lib/modules/5.8.11/source/include/linux/preempt.h:78,
                 from /nix/store/3mxsdizbhzhdjqx7f403pbby9nv48pqi-linux-5.8.11-dev/lib/modules/5.8.11/source/include/linux/spinlock.h:51,
                 from /build/virtualbox-6.1.10-modsrc/vboxdrv/linux/../SUPDrvInternal.h:79,
                 from /build/virtualbox-6.1.10-modsrc/vboxdrv/linux/SUPDrv-linux.c:32:
/build/virtualbox-6.1.10-modsrc/vboxdrv/linux/SUPDrv-linux.c: In function 'supdrvOSChangeCR4':
/build/virtualbox-6.1.10-modsrc/vboxdrv/linux/SUPDrv-linux.c:760:38: error: 'cpu_tlbstate' undeclared (first use in this function); did you mean 'cpuhp_state'?
  760 |     RTCCUINTREG uOld = this_cpu_read(cpu_tlbstate.cr4);
      |                                      ^~~~~~~~~~~~
```
**Additional context**
Add any other context about the problem here.
I use the latest kernel `boot.kernelPackages = pkgs.linuxPackages_latest;`

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.11, NixOS, 20.09beta482.b0a587f2efc (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09"`
 - channels(astrojhgu): `""`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/98948
