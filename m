From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lutris-free: broken on wayland / sway
Date: Sat, 13 Jun 2020 13:20:16 +0000
Message-ID: <90239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90239
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Lutris crashes on startup after the two popups.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixos.lutris-free`
2. `lutris`

**Screenshots**
```
> lutris
/usr/bin/ldconfig: Can't open cache file /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/etc/ld.so.cache
: No such file or directory2020-06-13 23:11:05,160: Failed to get libraries from ldconfig: Command '['/usr/bin/ldconfig', '-p']' returned non-zero exit status 1.
Error: couldn't find RGB GLX visual or fbconfig
2020-06-13 23:11:05,169: Invalid glxinfo received
2020-06-13 23:11:05,447: Running Lutris 0.5.2.1
2020-06-13 23:11:05,448: glxinfo is not available on your system, unable to detect driver version
2020-06-13 23:11:05,448: GPU: 8086:5912 1849:5912 using i915 drivers
2020-06-13 23:11:05,448: i386 libGL.so.1 missing (needed by opengl)
2020-06-13 23:11:05,448: x86_64 libGL.so.1 missing (needed by opengl)
2020-06-13 23:11:05,448: i386 libvulkan.so.1 missing (needed by vulkan)
2020-06-13 23:11:05,448: x86_64 libvulkan.so.1 missing (needed by vulkan)
2020-06-13 23:11:05,451: Vulkan is not available or your system isn't Vulkan capable
Fontconfig warning: "/nix/store/k5v4lkcmsdrl6qr4w36dfljbrzp1j532-etc/etc/fonts/fonts.conf", line 146: blank doesn't take any effect anymore. please remove it from your fonts.conf
2020-06-13 23:11:10,030: Updating DXVK versions

(.lutris-wrapped:13094): Gtk-WARNING **: 23:11:10.082: Could not find the icon 'lutris'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases
[1]    13092 segmentation fault (core dumped)  lutris
```

**Additional context**
Noticed that $LD_LIBRARY_PATH is unset.

Nixos hardware config
```
	hardware = {
		# Legacy applications
		opengl.driSupport32Bit = true;
		opengl.extraPackages32 = with pkgs.pkgsi686Linux; [ libva ];
		pulseaudio.support32Bit = true;

		pulseaudio.enable = true;
		bluetooth.enable = true;
		opengl.enable = true;
		opengl.driSupport = true;
	};
```

glx-info
```
name of display: :0
display: :0  screen: 0
direct rendering: Yes
server glx vendor string: SGI
server glx version string: 1.4
server glx extensions:
    ...
client glx vendor string: Mesa Project and SGI
client glx version string: 1.4
client glx extensions:
    ...
GLX version: 1.4
GLX extensions:
    ...
Extended renderer info (GLX_MESA_query_renderer):
    Vendor: Intel (0x8086)
    Device: Mesa Intel(R) HD Graphics 630 (KBL GT2) (0x5912)
```


**Notify maintainers**
@Chiiruno 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.16, NixOS, 20.09pre228622.029a5de0839 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre228622.029a5de0839"`
 - channels(josephtheengineer): `"nixos-19.09pre186326.62cb4f72282"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: lutris-free
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90239
