From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS does not boot with WQHD (1440p) displays in default configuration on amdgpu
Date: Sun, 09 Jan 2022 12:34:16 +0000
Message-ID: <154132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154132
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've recently switched out my old Full HD (1080p) monitors connected over HDMI, for new WQHD (1440p) monitors connected over DisplayPort. This worked fine out of the box on Windows. However, I could not boot into NixOS; during the boot process, presumably during KMS, the screen would blank completely with no way to get graphics back.

After some searching around, I ran into [this thread](https://forum.manjaro.org/t/can-not-boot-when-using-a-3440x1440-monitor/61456), which describes a similar issue, with roughly the same journalctl output as I had. It mentions that the problem can be resolved by doing early KMS; in the case of NixOS, this turned out to involve setting `boot.initrd.kernelModules = [ "amdgpu" ];`, which solved the issue and let the system boot correctly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have an existing install (using amdgpu) with 1080p monitors over HDMI?
2. Replace the monitors with 1440p monitors over DisplayPort.
3. Try to boot, run into a blank screen.

### Expected behavior
The system should boot correctly after switching out the monitors, without requiring further manual configuration.

### Screenshots
n/a, the screen is blank :)

### Additional context
The issue could be resolved on a NixOS level by automatically adding `amdgpu` to `boot.initrd.kernelModules`, at least when the `amdgpu` driver is being used. I don't know whether this has any undesirable tradeoffs.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.89, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(sven): `""`
 - channels(root): `"nixos-21.11.335005.c6019d8efb5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154132
