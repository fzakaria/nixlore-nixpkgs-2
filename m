From: "chafey" <chafey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 22.11 does not support AMD Raphael 7000 series integrated graphics
Date: Fri, 06 Jan 2023 15:58:55 +0000
Message-ID: <209327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209327
X-GitHub-Login: chafey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Following the getting started documentation for a graphical install using Gnome will result in blank screen on the latest AMD Raphael 7000 cpus when using integrated graphics

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch 22.11 Gnome, 64-bit Intel/AMD ISO on an AMD Raphael 7000 based system using integrated graphics
2. Observe that the installer comes up in 1024x768 mode on a 4k monitor
3. Install using the gnome desktop
4. Reboot
5. Observe that the system boots into a blank screen with a flash cursor in the upper left corner of the screen

### Expected behavior
1) The installer should come up using the full monitor resolution
2) After reboot, the display manager should come up instead of the blinking cursor

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I am pretty sure this is due to 22.11 using the LTS kernel 5.15 which does not have support for AMD Raphael integrated graphics which was added in 5.18.  I was able to workaround this by using a newer kernel version, but it took me several hours as a new user to figure out how to do this.  A workaround should be documented somewhere so new users with AMD Raphael chips using integrated graphics can successfully install NixOS.

### Notify maintainers

@ryantm - tagging you since documenting this is probably a good short term solution
@fricklerhandwerk - tagging you for documentation

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

This is from my install after I got it working by rebuilding with latest kernel:

```console
% ssh nixos "nix-shell -p nix-info --run \"nix-info -m\""
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.16, NixOS, 22.11 (Raccoon), 22.11.1421.e9ade2c8240`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209327
