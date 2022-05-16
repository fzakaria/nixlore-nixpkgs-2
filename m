From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update ly to 0.5.0
Date: Mon, 16 May 2022 02:07:24 +0000
Message-ID: <150515.c1127139968@nixpkgs.nixlore.dev>
In-Reply-To: <150515@nixpkgs.nixlore.dev>
References: <150515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150515#issuecomment-1127139968
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the following configuration:
```nix
{ config, pkgs, lib, ... }: {

  users.users.bjorn = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  environment.systemPackages = with pkgs; [
    vim
  ];
  services.xserver = {
    enable = true;
    layout = "us";
    desktopManager.enlightenment.enable = true;
    displayManager.ly = {
      enable = true;
      defaultUser = "bjorn";
    };
  };

  system.stateVersion = "20.09";
}
```

I get this at startup:
![image](https://user-images.githubusercontent.com/8378365/168507829-2034b105-b218-4396-8076-be4f190cab92.png)

My only issue, is https://github.com/fairyglade/ly/issues/248. Not sure if I need to do something on the module to avoid this, but I have no clues.

If you want to give a try, check it [here](https://github.com/WolfangAukang/nixpkgs/tree/ly-unstable).
