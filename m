From: "CallumDowling" <CallumDowling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry pi 4B mopidy iris service reading nix store permissions
Date: Sat, 08 Jul 2023 12:23:59 +0000
Message-ID: <242265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242265
X-GitHub-Login: CallumDowling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Getting this issue upon pressing the start-local scan button in iris webpage. 

```
Jul 08 21:34:32 nixos mopidy[854]: INFO     2023-07-08 21:34:32,745 [854:Thread-12] mopidy_iris.system
Jul 08 21:34:32 nixos mopidy[854]:   Running system action 'local_scan'
Jul 08 21:34:32 nixos mopidy[854]: ERROR    2023-07-08 21:34:32,754 [854:Thread-12] mopidy_iris.system
Jul 08 21:34:32 nixos mopidy[854]:   Password-less access to file:///nix/store/dhsvrz6njavdyxy3ywswpw7xiiamv1xb-mopidy-with-extensions-3.4.1/lib/python3.10/site-packages/mopidy_iris/system.sh was refused. Check your /etc/sudoers file.
Jul 08 21:34:32 nixos mopidy[854]: ERROR    2023-07-08 21:34:32,755 [854:Thread-12] mopidy_iris.system
Jul 08 21:34:32 nixos mopidy[854]:   Password-less access to file:///nix/store/dhsvrz6njavdyxy3ywswpw7xiiamv1xb-mopidy-with-extensions-3.4.1/lib/python3.10/site-packages/mopidy_iris/system.sh was refused. Check your /etc/sudoers file.
Jul 08 21:51:55 nixos mopidy[854]: ERROR    2023-07-08 21:51:55,418 [854:HttpServer] mopidy_iris.handlers
Jul 08 21:51:55 nixos mopidy[854]:   local variable 'data' referenced before assignment
Jul 08 21:52:04 nixos mopidy[854]: WARNING  2023-07-08 21:52:04,568 [854:FileBackend-3 (_actor_loop)] mopidy.file.library
Jul 08 21:52:04 nixos mopidy[854]:   Failed looking up file:///var/lib/mopidy: gst-resource-error-quark: "/var/lib/mopidy" is a directory. (5
```

The frontend just hangs with loading circle. I am aware mopidy runs as mopidy user so tried adding that to wheel to no avail.

### Steps To Reproduce
```
{ config, pkgs, ... }:
{
  imports =
    [
      ./hardware-configuration.nix
    ];

  system.stateVersion = "23.11"; # Did you read the comment?
  environment.systemPackages = with pkgs; [
    vim
    wget
    links2
    mopidy
    mopidy-iris
    mopidy-local
  ];

  #services.pipewire = {
  #  enable = true;
  #  alsa.enable = true;
  #  pulse.enable = true;
  #};

  users.users.cal = {
    isNormalUser = true;
    home = "/home/cal";
    extraGroups = [ "wheel" "networkmanager" "jackaudio" ];
  };

  users.users.mopidy = {
    isSystemUser = true;
    extraGroups = [ "wheel" "audio" "jackaudio" ];
  };

  hardware.enableRedistributableFirmware = true;

  boot.loader.raspberryPi.firmwareConfig = ''
    dtparam=audio=on
  '';
  sound.enable = true;
  hardware.pulseaudio.enable = true;
  networking.wireless.enable = true;
  };
  networking.firewall = {
    enable = true;
    allowPing = true;
    allowedTCPPorts = [ 6680 ]; # Mopidy-Iris
    allowedUDPPorts = [ 6680 ];
  };

  boot.initrd.availableKernelModules = [
    "usbhid"
    "usb_storage"
  ];

  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;

  boot = {
    tmpOnTmpfs = true;
    kernelParams = [
      "8250.nr_uarts=1"
      "console=ttyAMA0,115200"
      "console=tty1"
      "cma=128M"
    ];
  };

  services.openssh = {
    enable=true;
    passwordAuthentication=true;
    settings = {
      PermitRootLogin="yes";
      PasswordAuthentication=true;
    };
  };

  services.mopidy = {
    enable = true;
    extensionPackages = with pkgs; [ mopidy-iris mopidy-local ];
    configuration = ''
      [mpd]
      enabled = true
      hostname = ::

      [http]
      enabled = true
      hostname = ::
      port = 6680
      zeroconf = Mopidy HTTP server on musicpi

      [iris]
      enabled = true
      country = au
      locale = en_US
                                                                                                                    
      [audio]                                                                                                       
      output = alsasink device=hw:1,0                                                                               
                                                                                                                    
      [local]                                                                                                       
      media_dir = /home/cal/Music                                                                                   
                                                                                                                    
    '';                                                                                                             
  }; 
  time.timeZone = "Australia/Brisbane";                                                                             
} 
```
### Expected behavior
My music directory ought to be scanned

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/22888330/5cfb4c6c-1e0f-4594-8c47-53a457f79c6a)

### Additional context
Extra question is is should mopidyctl be provided in this package as per https://docs.mopidy.com/en/latest/running/service/? 
I am new to both nixos and mopidy.

### Notify maintainers
@fpletz 


### Versions
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.36, NixOS, 23.11 (Tapir), 23.11pre500597.0fbe93c5a7c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


[root@nixos:~]# ls -l $(which mopidy)                    
lrwxrwxrwx 1 root root 67 Jan  1  1970 /run/current-system/sw/bin/mopidy -> /nix/store/ml5rm7xg9lf3n0maa2xqps6i3sdzbaaz-mopidy-3.4.1/bin/mopidy
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242265
