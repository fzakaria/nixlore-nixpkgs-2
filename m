From: "John-Rodriguez-Git" <John-Rodriguez-Git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: Missing toolbar icons
Date: Wed, 14 Jul 2021 20:54:13 +0000
Message-ID: <130034.c880202497@nixpkgs.nixlore.dev>
In-Reply-To: <130034@nixpkgs.nixlore.dev>
References: <130034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130034#issuecomment-880202497
X-GitHub-Login: John-Rodriguez-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have KDE and cinnamon. I tried it with KDE this time:
![Screenshot_20210714_224948](https://user-images.githubusercontent.com/87267596/125691072-ecac36f5-3cd6-47bd-adc6-f655e48af9e6.png)
```
virtualisation.libvirtd.enable = true;
users.mutableUsers = true;            
sound.enable = true;
networking.networkmanager.enable = true;
      services.flatpak.enable = true;
programs.fish.enable = true;
programs.firejail = {
enable = true;
wrappedBinaries = {
firefox = {
    executable = "${lib.getBin pkgs.firefox}/bin/firefox";
    profile = "${pkgs.firejail}/etc/firejail/firefox.profile";
  };
  mpv = {
    executable = "${lib.getBin pkgs.mpv}/bin/mpv";
    profile = "${pkgs.firejail}/etc/firejail/mpv.profile";
  };
};
};

  # networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # The global useDHCP flag is deprecated, therefore explicitly set to false here.
  # Per-interface useDHCP will be mandatory in the future, so this generated config
  # replicates the default behaviour.
  networking.useDHCP = false;
  networking.interfaces.enp3s0.useDHCP = true;

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  # };

  # Enable the X11 windowing system.
  services.xserver.enable = true;
services.cinnamon.apps.enable = true;
services.xserver.desktopManager.cinnamon.enable = true;

  # Enable the Plasma 5 Desktop Environment.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
  

  # Configure keymap in X11
  services.xserver.layout = 
```
