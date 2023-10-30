From: "J-Swift" <J-Swift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Mon, 30 Oct 2023 16:32:55 +0000
Message-ID: <242359.c1785594558@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1785594558
X-GitHub-Login: J-Swift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evanrichter yeah there is some stuff in the nixos-hardware configs (https://github.com/NixOS/nixos-hardware/blob/master/common/cpu/intel/default.nix and https://github.com/NixOS/nixos-hardware/blob/master/common/gpu/intel/default.nix), I added my own jellyfin service wrapper to do as you describe. Here is what I've got for reference (`intelDriverVersion` is just a variable I'm using to indicate which kernel driver to use, but I've only verified it works with `iHD` locally):

```
{
  # https://jellyfin.org/docs/general/aministration/hardware-acceleration/intel/#linux-setups
  users.users."${config.services.jellyfin.user}".extraGroups = [ "render" ];

  hardware.opengl = {
    enable = true;
    extraPackages = with pkgs; [
      (if intelDriverVersion == "iHD" then intel-media-driver else intel-vaapi-driver)
      intel-ocl
      vaapiVdpau
      libvdpau-va-gl
    ];
  };

  boot.initrd.kernelModules = [ "i915" ];
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = if intelDriverVersion == "iHD" then "iHD" else "i965";
    VDPAU_DRIVER = "va_gl";
    ONEVPL_SEARCH_PATH = lib.strings.makeLibraryPath (with pkgs; [oneVPL-intel-gpu intel-media-sdk]);
  };

  systemd.services.jellyfin.environment = {
    LIBVA_DRIVER_NAME = if intelDriverVersion == "iHD" then "iHD" else "i965";
    VDPAU_DRIVER = "va_gl";
    ONEVPL_SEARCH_PATH = lib.strings.makeLibraryPath (with pkgs; [oneVPL-intel-gpu intel-media-sdk]);
  };

  # NOTE(jpr): useful debugging tools you can enable
  # environment.systemPackages = [
  #   pkgs.pciutils
  #   pkgs.libva-utils
  #   pkgs.intel-gpu-tools
  #   pkgs.jellyfin-ffmpeg
  # ];
}
