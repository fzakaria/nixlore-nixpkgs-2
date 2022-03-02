From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chrome/chromium doesn't launch correctly and breaks other running programs
Date: Wed, 02 Mar 2022 15:51:41 +0000
Message-ID: <162499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162499
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce

Steps to reproduce the behavior:
1. run chrome
2. `Maximum number of clients reachedlibva error: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed`
3. try to change i3 workspace via clicking polybar or try run rofi
4. get `Maximum number of clients reached` on the other stuff

### Expected behavior
A clear and concise description of what you expected to happen.

Expected chrome to launch and run normally

### Screenshots
If applicable, add screenshots to help explain your problem.
```
λ google-chrome-stable
Maximum number of clients reachedlibva error: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
[29133:29284:0302/153044.393304:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[29133:29284:0302/153044.393720:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[29133:29284:0302/153044.394223:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[29133:29186:0302/153047.476202:ERROR:chrome_browser_main_extra_parts_metrics.cc(227)] START: ReportBluetoothAvailability(). If you don't see the END: message, this is crbug.com/1216328.
[29133:29186:0302/153047.476216:ERROR:chrome_browser_main_extra_parts_metrics.cc(230)] END: ReportBluetoothAvailability()
```
error log from polybar clicking stuff only while chrome is up:
```
error: module/i3: Failed to connect to i3: errno 111 (Connection refused)
error: module/i3: Failed to connect to i3: errno 111 (Connection refused)
error: module/i3: Failed to connect to i3: errno 111 (Connection refused)
error: module/i3: Failed to connect to i3: errno 111 (Connection refused)
error: module/i3: Failed to connect to i3: errno 111 (Connection refused)
```
launching rofi with chrome up:
```
λ rofi
Maximum number of clients reached
(process:29375): X11Helper-WARNING **: 15:30:47.140: Failed to open display: :0

(process:29375): Rofi-WARNING **: 15:30:47.141: Connection has error
```
### Additional context
Add any other context about the problem here.

I'm on an nvidia laptop using prime.sync, currently on my external monitor config

This should be all my graphics related config:
```
{ pkgs, config, lib, ... }:

{
  # <nixos-hardware/common/gpu/nvidia.nix>
  # <nixos-hardware/lenovo/thinkpad/x1-extreme/default.nix>


  services.xserver.dpi = 96;
  # Hardware encoding
  nixpkgs.config.packageOverrides = pkgs: {
    vaapiIntel = pkgs.vaapiIntel.override { enableHybridCodec = true; };
  };
  # Optimus
  hardware = {
    # bumblebee.enable = true;
    opengl = {
      enable = true;
      driSupport32Bit = true; # steam fix
      extraPackages = with pkgs; [
        intel-media-driver # LIBVA_DRIVER_NAME=iHD
        vaapiIntel         # LIBVA_DRIVER_NAME=i965 (older but works better for Firefox/Chromium)
        vaapiVdpau
        libvdpau-va-gl
      ];
    };
    nvidia = {
      modesetting.enable = true;
      # package = nvidiaPackage;
      powerManagement.enable = false;
      # prime.sync.enable = true;
      prime = {
        offload.enable = true;
        # Bus ID of the Intel GPU.
        intelBusId = "PCI:0:2:0";
        # Bus ID of the NVIDIA GPU.
        nvidiaBusId = "PCI:1:0:0";
      };
    };
  };
  environment.variables = { MONITOR = "DP-0"; };
  environment.sessionVariables = { MONITOR = "DP-0"; };
  specialisation = {
    external-display.configuration = {
      system.nixos.tags = [ "external-display" ];
      hardware.nvidia.prime.offload.enable = lib.mkForce false;
      hardware.nvidia.powerManagement.enable = lib.mkForce false;

      environment.variables = { MONITOR = lib.mkForce "DP-1"; };
      environment.sessionVariables = { MONITOR = lib.mkForce "DP-1"; };
    };
  };
}
```
```
λ lsmod | grep "kms\|drm"
nvidia_drm             73728  15
nvidia_modeset       1163264  37 nvidia_drm
drm_kms_helper        307200  2 nvidia_drm,i915
syscopyarea            16384  1 drm_kms_helper
sysfillrect            16384  1 drm_kms_helper
sysimgblt              16384  1 drm_kms_helper
fb_sys_fops            16384  1 drm_kms_helper
drm                   643072  24 drm_kms_helper,nvidia,nvidia_drm,i915,ttm
i2c_core              102400  14 i2c_designware_platform,videodev,i2c_designware_core,drm_kms_helper,i2c_algo_bit,rmi_smbus,ee1004,nvidia,i2c_smbus,thinkpad_acpi,i2c_i801,i915,psmouse,drm
backlight              24576  5 video,drm_kms_helper,thinkpad_acpi,i915,drm
agpgart                49152  3 intel_gtt,ttm,drm
```
The only other thing that might maybe be related is I override pipewire to remove bluez

`pipewire = prev.pipewire.override { bluezSupport = false; };`

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.25, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(root): `""`
 - channels(jk): `""`
 - nixpkgs: `/nix/store/c2kq57hv8hlnv43x5yvf64drfix1bnhq-source`
   - rev: `18bd82edcc752d6a0e6cce1401ba0c81353a03ca`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162499
