From: "MaxSchlueter" <MaxSchlueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: unable to create new keyring
Date: Mon, 23 May 2022 14:33:13 +0000
Message-ID: <174099.c1134756248@nixpkgs.nixlore.dev>
In-Reply-To: <174099@nixpkgs.nixlore.dev>
References: <174099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1134756248
X-GitHub-Login: MaxSchlueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using a desktop environment that's managed by home-manager, so i got in my system's configuration:
```
services.xserver = {
  enable = true;

  displayManager = {
    lightdm.enable = true;
  };

  desktopManager.session = [
    {
      name = "home-manager";
      start = ''
        ${pkgs.runtimeShell} $HOME/.hm-xsession &
        waitPID=$!
      '';
    }
  ];
};
```
and in my home-manager configuration:
```
xsession = {
  enable = true;

  windowManager.bspwm = {
    enable = true;
    ...
  };

  scriptPath = ".hm-xsession";
};
```
