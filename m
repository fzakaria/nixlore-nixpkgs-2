From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nut: nut-scanner can't find dynamic libraries at runtime
Date: Sun, 28 Jun 2020 16:04:25 +0000
Message-ID: <91730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91730
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Network UPS Tools (`nut`), ships a `nut-scanner` binary to enumerate currently connected power devices.  On my system `nut-scanner` looks for libraries like `libusb-0.1.so` in hardcoded paths like `/usr/lib64` and fails to find them.  I see that the `nut` package wraps the `nut-scanner` binary to override `LD_LIBRARY_PATH` with correct values, but `nut-scanner` loads these libraries manually with `lt_dlopen` and doesn't seem to respect `LD_LIBRARY_PATH`.

**To Reproduce**
```
> nix-shell -p nut
$ nut-scanner
USB library not found. USB search disabled.
Neon library not found. XML search disabled.
AVAHI client library not found. AVAHI search disabled.
IPMI library not found. IPMI search disabled.
No start IP, skipping NUT bus (old connect method)

$ strace nut-scanner
...
openat(AT_FDCWD, "/nix/store/yzs5y9sr5i6s4b7awln4ng8j9bamd09x-nut-2.7.4/lib", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
fstat(3, {st_mode=S_IFDIR|0555, st_size=16, ...}) = 0
brk(NULL)                               = 0x1839000
brk(0x185a000)                          = 0x185a000
getdents64(3, 0x18392d0 /* 16 entries */, 32768) = 608
getdents64(3, 0x18392d0 /* 0 entries */, 32768) = 0
close(3)                                = 0
openat(AT_FDCWD, "/usr/lib64", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/lib64", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/lib", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/lib", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/local/lib", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
write(2, "USB library not found. USB searc"..., 44USB library not found. USB search disabled.
) = 44
...
```

**Expected behavior**
`nut-scanner` should be able to load libraries at runtime from dependencies like `libusb-compat-0_1`.

**Additional information**
As a quick and dirty test, I added `libusb-compat-0_1` to my systemPackages, added an overlay to a local copy of the nut source...

```
self: super: {
  nut = super.nut.overrideAttrs(oldAttrs: {
    src = ~/Downloads/nut-2.7.4;
  });
}
```

... and directly patched the nut-scanner source to look in `/run/current-system`.

```
// nut-scanner/nutscan-init.c:46
char * search_paths[] = {
	LIBDIR,
	"/usr/lib64",
	"/lib64",
	"/usr/lib",
	"/lib",
	"/usr/local/lib",
        "/run/current-system/sw/lib",
	NULL
};
```

This allowed `nut-scanner` to find `libusb-0.1.so` and proceed with USB support.  I'm not sure what the proper fix would be though.

**Notify maintainers**
CC @nbp 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.47, NixOS, 20.09pre231796.22a81aa5fc1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre231796.22a81aa5fc1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91730
