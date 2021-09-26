From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09][21.03] PRIME render offload doesn't work on latest builds
Date: Sun, 26 Sep 2021 23:11:06 +0000
Message-ID: <98942.c927388949@nixpkgs.nixlore.dev>
In-Reply-To: <98942@nixpkgs.nixlore.dev>
References: <98942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98942#issuecomment-927388949
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's the curious thing. With wayland (not x11) everything works, except the NVIDIA settings app, with GDM. Things do not work with lightdm. `nvidia-offload glxgears` displays the gears, `nvidia-offload glxinfo` lists the NVIDIA GPU (while plain `glxinfo` lists the other GPU). Given NVIDIA shenanigans, this will probably change.
> 
> I have an AMD (Renior) and NVIDIA laptop.
> 
> My config:
> 
> ```nix
>  { config, pkgs, ... }:
> 
> let
>   nvidia-offload = pkgs.writeShellScriptBin "nvidia-offload" ''
>     export __NV_PRIME_RENDER_OFFLOAD=1
>     export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
>     export __GLX_VENDOR_LIBRARY_NAME=nvidia
>     export __VK_LAYER_NV_optimus=NVIDIA_only
>     exec -a "$0" "$@"
>   '';
> in
> {
>   system.autoUpgrade.channel = "https://nixos.org/channels/nixos-21.05/";
>   nixpkgs.config.allowUnfree = true;
>   
>   imports =
>     [ # Include the results of the hardware scan.
>       ./hardware-configuration.nix
>     ];
> 
>   # Use the systemd-boot EFI boot loader.
>   boot.loader.systemd-boot.enable = true;
>   boot.loader.efi.canTouchEfiVariables = true;
> 
>   networking.hostName = "jono-laptop"; # Define your hostname.
>   # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
> 
>   # Set your time zone.
>   time.timeZone = "America/New_York";
> 
>   # The global useDHCP flag is deprecated, therefore explicitly set to false here.
>   # Per-interface useDHCP will be mandatory in the future, so this generated config
>   # replicates the default behaviour.
>   networking.useDHCP = false;
>   networking.interfaces.eno1.useDHCP = true;
>   networking.interfaces.wlp4s0.useDHCP = true;
> 
>   # Configure network proxy if necessary
>   # networking.proxy.default = "http://user:password@proxy:port/";
>   # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";
> 
>   # Select internationalisation properties.
>   # i18n.defaultLocale = "en_US.UTF-8";
>   # console = {
>   #   font = "Lat2-Terminus16";
>   #   keyMap = "us";
>   # };
> 
>   # Enable the X11 windowing system.
>   services.xserver.enable = true;
>   services.xserver.displayManager.gdm.enable = true;
>   services.xserver.displayManager.gdm.wayland = true;
>   services.xserver.displayManager.gdm.nvidiaWayland = true;
>   services.xserver.desktopManager.gnome.enable = true;
>   services.xserver.videoDrivers = [ "modeset" "nvidia" ];
>   hardware.nvidia = {
>     powerManagement.enable = true;
>     modesetting.enable = true;
>     prime = {
>       offload.enable = true;
>       amdgpuBusId = "PCI:5:0:0";
>       nvidiaBusId = "PCI:1:0:0";
>     };
>   };
>   
> 
>   # Configure keymap in X11
>   services.xserver.layout = "us";
>   # services.xserver.xkbOptions = "eurosign:e";
> 
>   # Enable CUPS to print documents.
>   # services.printing.enable = true;
> 
>   # Enable sound.
>   sound.enable = true;
>   hardware.pulseaudio.enable = true;
> 
>   # Enable touchpad support (enabled default in most desktopManager).
>   services.xserver.libinput.enable = true;
> 
>   # Define a user account. Don't forget to set a password with ‘passwd’.
>   users.users.jono = {
>      isNormalUser = true;
>      extraGroups = [
>       "video"
>       "networkmanager"
>       "wheel"
>      ]; # Enable ‘sudo’ for the user.
>   };
>   
>   environment.systemPackages = with pkgs;[
>     nvidia-offload
>   ];
>   services.udev.packages = with pkgs; [ gnome3.gnome-settings-daemon ];
> 
>   # Some programs need SUID wrappers, can be configured further or are
>   # started in user sessions.
>   # programs.mtr.enable = true;
>   programs.gnupg.agent = {
>      enable = true;
>      enableSSHSupport = true;
>   };
> 
>   # List services that you want to enable:
> 
>   # Enable the OpenSSH daemon.
>   services.openssh.enable = true;
> 
>   # Open ports in the firewall.
>   # networking.firewall.allowedTCPPorts = [ ... ];
>   # networking.firewall.allowedUDPPorts = [ ... ];
>   # Or disable the firewall altogether.
>   # networking.firewall.enable = false;
> 
>   # This value determines the NixOS release from which the default
>   # settings for stateful data, like file locations and database versions
>   # on your system were taken. It‘s perfectly fine and recommended to leave
>   # this value at the release version of the first install of this system.
>   # Before changing this value read the documentation for this option
>   # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
>   system.stateVersion = "21.05"; # Did you read the comment?
> 
> }
> ```

Curious, I got access to my PRIME laptop again and did a quick test with GDM and LightDM testing only X11.

In GDM I have the following error:

![image](https://user-images.githubusercontent.com/53131727/134827194-45d76598-c68f-4759-bd93-df66bb2413e1.png)

I was using gdm only with `services.xserver.displayManager.gdm.enable = true;`.

In LightDM it works perfectly.

I did these tests in the same round without rebooting.

I did this to see if other DMs had the error: `gkr-pam: unable to locate daemon control file`.

I'm using AwesomeWM (X11 Only) with NixOS Hardware settings for NVIDIA (https://github.com/NixOS/nixos-hardware/blob/master/common/gpu/nvidia.nix).
