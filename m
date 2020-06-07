From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualisation.virtualbox.host.enableExtensionPack build: No space left on device
Date: Sun, 07 Jun 2020 22:33:22 +0000
Message-ID: <89774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89774
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The nixos option for VirtualBox's build is failing. The error message is "No space left on device."

In the past, the build has succeeded in the past on a machine with 50 GB of free disk space and 8 GB total RAM.

My machine has 112 GB of free space. It has 16 GB of RAM, and `htop` says I have 5 GB of RAM free.

**To Reproduce**
Steps to reproduce the behavior:
1. Add the following to configuration.nix (exclude braces needed for syntax highlighting)
```nix
{ virtualisation.virtualbox.host = {
    enable = true;
    enableExtensionPack = true;
}; }
```
2. Run `sudo nixos-rebuild switch --upgrade`
3. Observe that the build failed, stating "No space left on device"
```
{standard input}: Assembler messages:
{standard input}: Fatal error: can't write 3 bytes to section .text of /build/VirtualBox-6.1.6/out/linux.amd64/release/obj/RuntimeR3/common/zip/xarvfs.o: 'No space left on device'
{standard input}: Fatal error: can't close /build/VirtualBox-6.1.6/out/linux.amd64/release/obj/RuntimeR3/common/zip/xarvfs.o: No space left on device
kmk: *** [/build/VirtualBox-6.1.6/kBuild/footer-pass2-compiling-targets.kmk:277: /build/VirtualBox-6.1.6/out/linux.amd64/release/obj/RuntimeR3/common/zip/xarvfs.o] Error 1
../kernel/sys.c:2656:1: fatal error: error writing to /build/ccJZzggZ.s: No space left on device
 2656 | }
      | ^
compilation terminated.
make[2]: *** [../scripts/Makefile.build:280: kernel/sys.o] Error 1
make[1]: *** [/build/linux-5.3.16/Makefile:1085: kernel] Error 2
make: *** [/build/linux-5.3.16/Makefile:179: sub-make] Error 2
builder for '/nix/store/r3i4dnsxp2h1q2rj3zkzm3dnmbhvd1il-linux-5.3.16.drv' failed with exit code 2
note: build failure may have been caused by lack of free disk space
cannot build derivation '/nix/store/b82346j73bx43cw9sj8r5xj4l4jx4786-nixos-system-xps-ajanse-20.09pre228622.029a5de0839.drv': 1 dependencies couldn't be built
```
**Expected behavior**
I expect the rebuild to succeed, as it has in the past with these options enabled.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@cdepillabout

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.7, NixOS, 20.09pre223023.fce7562cf46 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(ajanse): `"nixos-20.09pre218613.ae6bdcc5358"`
 - channels(root): `"nixos-20.09pre228622.029a5de0839"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - virtualisation.virtualbox.host
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89774
