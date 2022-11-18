From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't disable services.gnome.gnome-keyring to replace it with home manager services.pass-secret-service
Date: Fri, 18 Nov 2022 18:47:17 +0000
Message-ID: <201766.c1320403493@nixpkgs.nixlore.dev>
In-Reply-To: <201766@nixpkgs.nixlore.dev>
References: <201766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201766#issuecomment-1320403493
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. That did work. Here is my full configuration if someone else is searching for this.

configuration.nix
```
  services = {
    xserver = {
      enable = true;
      displayManager.gdm.enable = true;
      desktopManager.gnome.enable = true;
    };
    gnome.gnome-keyring = pkgs.lib.mkForce { enable = false; };
  };
```

home-manager
```
  services.pass-secret-service.enable = true;
  programs = {
    password-store = {
      enable = true;
      settings = {
        PASSWORD_STORE_DIR = ".password-store"; # pypass will search for this folder in your home directory DON'T ADD ~/
      };
    };
  };
```
