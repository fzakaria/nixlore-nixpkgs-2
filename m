From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmware-workstation 17 does not start under (X)Wayland
Date: Wed, 23 Aug 2023 10:00:53 +0000
Message-ID: <250944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250944
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
vmware-workstation does not start and complains about missing library dependencies.



### Steps To Reproduce
Steps to reproduce the behavior:
1. Apply this snippet:
```nix
{ pkgs, ... }:

{
  # Unfortunately, VMware remains the only easy way to interoperate with ESXi and have GPU accelerated graphics.
  virtualisation.vmware.host.enable = true;

  # VMware conflicts with KVM.
  boot.blacklistedKernelModules = [ "kvm" "kvmgt" "kvm_intel" "kvm_amd" ];

  # It doesn't work correctly with transparent hugepages.
  # OR IBT??
  boot.kernelParams = [ "transparent_hugepage=madvise" "ibt=off" ];
}
```
2. Try to launch VMware workstation.
3. BANG - vmware does not launch. Instead, it complains:
```
[AppLoader] Cannot get library dependencies. (4a)
[AppLoader] Fallback to use all shipped libraries.
``` 

No further logs, exits with code 1.

As far as I can tell from the strace logs, the relevant bit is this:
```
openat(AT_FDCWD, "/nix/store/i76xrlb3i3xkq9p05m5367ay4x223rg2-vmware-workstation-17.0.0/lib/vmware/lib", O_RDONLY|O_DIRECTORY) = 4
newfstatat(4, "libvmplayer.so", {st_mode=S_IFDIR|0555, st_size=28, ...}, 0) = 0
newfstatat(4, "libvmware-app-control.so", {st_mode=S_IFDIR|0555, st_size=48, ...}, 0) = 0
newfstatat(4, "libvmware-enter-serial.so", {st_mode=S_IFDIR|0555, st_size=50, ...}, 0) = 0
newfstatat(4, "libvmware-fuseUI.so", {st_mode=S_IFDIR|0555, st_size=38, ...}, 0) = 0
newfstatat(4, "libvmware-gksu.so", {st_mode=S_IFDIR|0555, st_size=64, ...}, 0) = 0
newfstatat(4, "libvmware-modconfig.so", {st_mode=S_IFDIR|0555, st_size=44, ...}, 0) = 0
newfstatat(4, "libvmware-netcfg.so", {st_mode=S_IFDIR|0555, st_size=38, ...}, 0) = 0
newfstatat(4, "libvmware-tray.so", {st_mode=S_IFDIR|0555, st_size=34, ...}, 0) = 0
newfstatat(4, "libvmware-zenity.so", {st_mode=S_IFDIR|0555, st_size=38, ...}, 0) = 0
newfstatat(4, "libvmware.so", {st_mode=S_IFDIR|0555, st_size=24, ...}, 0) = 0
newfstatat(4, "liblicenseTool.so", {st_mode=S_IFDIR|0555, st_size=34, ...}, 0) = 0
newfstatat(4, "libvmblock-fuse.so", 0x7ffeaf549f40, 0) = -1 ENOENT (No such file or directory)
newfstatat(4, "libvmware-modconfig-console.so", {st_mode=S_IFDIR|0555, st_size=60, ...}, 0) = 0
newfstatat(4, "libvmware-setup-helper.so", {st_mode=S_IFDIR|0555, st_size=50, ...}, 0) = 0
newfstatat(4, "libvmware-mount.so", {st_mode=S_IFDIR|0555, st_size=36, ...}, 0) = 0
newfstatat(4, "libvmware-vprobe.so", {st_mode=S_IFDIR|0555, st_size=38, ...}, 0) = 0
newfstatat(4, "libbasichttp.so", {st_mode=S_IFDIR|0555, st_size=30, ...}, 0) = 0
newfstatat(4, "libcds.so", {st_mode=S_IFDIR|0555, st_size=18, ...}, 0) = 0
newfstatat(4, "libgvmomi.so", {st_mode=S_IFDIR|0555, st_size=24, ...}, 0) = 0
newfstatat(4, "libvmwarebase.so", {st_mode=S_IFDIR|0555, st_size=32, ...}, 0) = 0
newfstatat(4, "libvmwareui.so", {st_mode=S_IFDIR|0555, st_size=28, ...}, 0) = 0
newfstatat(4, "libvnetlib.so", {st_mode=S_IFDIR|0555, st_size=26, ...}, 0) = 0
newfstatat(4, "libnfc-types.so", 0x7ffeaf549f40, 0) = -1 ENOENT (No such file or directory)
newfstatat(4, "libssoclient.so", 0x7ffeaf549f40, 0) = -1 ENOENT (No such file or directory)
newfstatat(4, "libvim-types.so", 0x7ffeaf549f40, 0) = -1 ENOENT (No such file or directory)
newfstatat(4, "libvmacore.so", 0x7ffeaf549f40, 0) = -1 ENOENT (No such file or directory)
newfstatat(4, "libvmomi.so", 0x7ffeaf549f40, 0) = -1 ENOENT (No such file or directory)
newfstatat(4, "diskLibWrapper.so", 0x7ffeaf549f40, 0) = -1 ENOENT (No such file or directory)
newfstatat(4, "libsvga3dsw.so", {st_mode=S_IFDIR|0555, st_size=28, ...}, 0) = 0
newfstatat(4, "libcrypto.so.1.1", {st_mode=S_IFDIR|0555, st_size=32, ...}, 0) = 0
newfstatat(4, "libcurl.so.4", {st_mode=S_IFDIR|0555, st_size=24, ...}, 0) = 0
newfstatat(4, "libssl.so.1.1", {st_mode=S_IFDIR|0555, st_size=26, ...}, 0) = 0
access("/nix/store/i76xrlb3i3xkq9p05m5367ay4x223rg2-vmware-workstation-17.0.0/lib/vmware/lib/libvmware.so/libvmware.so", F_OK) = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7facd5c36a10) = 97517
wait4(97517, [{WIFEXITED(s) && WEXITSTATUS(s) == 79}], 0, NULL) = 97517
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=97517, si_uid=1000, si_status=79, si_utime=0, si_stime=0} ---
write(3, "2023-08-23T09:33:23.915Z Er(02) "..., 123) = 123
write(3, "2023-08-23T09:33:23.915Z In(05) "..., 173) = 173
pipe2([5, 6], 0)                        = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7facd5c36a10) = 97518
write(3, "2023-08-23T09:33:23.916Z In(05) "..., 81) = 81
close(6)                                = 0
read(5, "", 1048575)                    = 0
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=97518, si_uid=1000, si_status=2, si_utime=0, si_stime=0} ---
close(5)                                = 0
wait4(97518, [{WIFEXITED(s) && WEXITSTATUS(s) == 2}], 0, NULL) = 97518
write(3, "2023-08-23T09:33:23.916Z Er(02) "..., 74) = 74
write(2, "[AppLoader] Cannot get library d"..., 50[AppLoader] Cannot get library dependencies. (4a)
) = 50
write(3, "2023-08-23T09:33:23.916Z No(04) "..., 81) = 81
write(2, "[AppLoader] Fallback to use all "..., 51[AppLoader] Fallback to use all shipped libraries.
) = 51
```

So it is missing at least:
- `libvmblock-fuse.so`
  - there is a `libvmware-vmblock-fuse.so` in the `$out/lib/vmware/lib` folder.
- `libnfc-types.so`
  - Just plain missing.
- `libssoclient.so`, `libvim-types.so`, `ibvmacore.so` and `libvmomi.so` 
  - They are in the ovftool component - `$out/lib/vmware-ovftool`
- `diskLibWrapper.so`
  - No idea where it comes from.

### Expected behavior
VMware Workstation launches.

### Additional context
I am running Hyprland (Wayland), but with Xwayland configured.

### Notify maintainers

@cawilliamson @deinferno @WolfangAukang (You fixed a missing dependency last)

### Metadata
```console
vifino@snip> nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7-zen1, NixOS, 23.11 (Tapir), 23.11.20230821.91a22f7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250944
