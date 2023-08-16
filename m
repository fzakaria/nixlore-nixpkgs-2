From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: firewalld pkg support inside networking option (only iptables and nftables are supported) or please create services.firewalld with options
Date: Wed, 16 Aug 2023 20:23:37 +0000
Message-ID: <249609.c1681222640@nixpkgs.nixlore.dev>
In-Reply-To: <249609@nixpkgs.nixlore.dev>
References: <249609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249609#issuecomment-1681222640
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also there is a bug with firewalld
```
  # Exclude packages
  environment.gnome.excludePackages = with pkgs; [
    gnome-tour 
    iptables-legacy
    nftables
  ];

  # Packages to install
  environment.systemPackages = with pkgs; [
    # Gnome
    gnome.nautilus
    gnome.gnome-tweaks
    tilix
    gnome.gnome-calculator
    gnome.gnome-maps
    gnome.eog
    gnome.evince
    gnome.gnome-disk-utility
    gnomeExtensions.hide-activities-button
    gnomeExtensions.no-overview
    gnomeExtensions.ip-finder
    gnomeExtensions.light-shell
    gnomeExtensions.appindicator 
    # Network tools
    wget
    curl
    nmap
    dig
    traceroute
    mtr
    netcat
    gns3-gui
    gns3-server
    # Privacy
    protonvpn-gui
    keepassxc
    # Backup setup guide: https://inv.pistasjis.net/watch?v=asZX2YbTaNE
    vorta
    # Office
    yt-dlp
    vim
    hunspell
    hunspellDicts.pl_PL
    obsidian
    calibre
    freeoffice
    vscodium
    vlc
    krita
    inkscape
    # System
    pstree
    logrotate
    rsyslog
    strace
    sysstat
    lsof
    tree
    virt-manager
    virt-viewer
    ntfs3g
    qemu
    libvirt
    xdg-desktop-portal
    # Programing
    git
    # Automation tools
    ansible
    # Security
    firewalld <-----------------------------
    aide
    chkrootkit
    lynis
    usbguard-notifier
  ];

 2. `sudo nixos-rebuild switch`
 3. 
 ``
[xol@f32219db85cad7598ad495297a3e1b08:~] sudo systemctl status firewalld
Unit firewalld.service could not be found.
```
