From: "ashkan-leo" <ashkan-leo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NVIDIA Graphics Cards are not correctly drived
Date: Mon, 29 Nov 2021 05:46:57 +0000
Message-ID: <147805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147805
X-GitHub-Login: ashkan-leo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

I am trying to setup my nvidia graphics cards. I have a headless system that I connect to using ssh. The systems has two nvidia graphics cards (RTX 3060).

So far, I have added the following to my configurations:
```nix
services.xserver = {
  videoDrivers = [ "nvidia" ];
  enable = true;
  exportConfiguration = true;
  displayManager.startx.enable = true;
  deviceSection = ''
    Option      "AllowEmptyInitialConfiguration"
  '';
};
hardware.nvidia.nvidiaPersistenced = true;
hardware.nvidia.powerManagement.enable = true;
```
I can verify see that `nvidia-smi` is returning the information for the graphics cards.

The main issues is that as soon as I install the drivers as described above, the fans are turned off. Before executing the configs, the fans are functional.

I can also verify that I can "control" the fan speeds-- very unreliably -- using the nvidia-setting command. It is unreliable because nvidia-setting command is unable to talk to the X server after approximately 20 minutes of boot time.

I am wondering why the automatic fan speed it disabled and how I can re-enable it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a system with nvidia graphics cards.
2. Enable the driver as above.
3. run nvidia-smi
4. observe the fan speed is 0%.

### Expected behavior
The fans must remain on

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I am using two Geforce RTX 3060 with the latest propitiatory drivers. The system is not connected to a monitor.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: services.xserver
# a list of nixos modules affected by the problem
module: hardware.nvidia
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147805
