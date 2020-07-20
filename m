From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jack,pulseaudio: fix pulse connection to jackd service
Date: Mon, 20 Jul 2020 16:48:16 +0000
Message-ID: <93431.c661177614@nixpkgs.nixlore.dev>
In-Reply-To: <93431@nixpkgs.nixlore.dev>
References: <93431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93431#issuecomment-661177614
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to get this working with 20.03 VM with user and groups like so
```nix
  users.users.jane = {
    isNormalUser = true;
    extraGroups = [ "wheel" "audio" "jackaudio" ];
  };
```

Most of the VM config:
```nix
  environment.systemPackages = with pkgs; [
    wget vim
    jack2Full
    qjackctl
    (mpv.override { jackaudioSupport = true; })
    pavucontrol
  ];

  sound.enable = true;
  hardware.pulseaudio = {
    enable = true;
    package = pkgs.pulseaudioFull;
  };

  services.jack.jackd = {
    enable = true;
    # extraOptions = [ "-dalsa" "-dhw:S3" "-r44100" "-p1024" "-n2" ];
  };

  services.xserver.enable = true;
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.jane = {
    isNormalUser = true;
    extraGroups = [ "wheel" "audio" "jackaudio" ]; # Enable ‘sudo’ for the user.
  };
```

Env vars might cause trouble if you don't reboot or log-out and log-in again.
