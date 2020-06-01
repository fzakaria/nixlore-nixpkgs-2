From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: deterministic .desktop file
Date: Mon, 01 Jun 2020 09:18:57 +0000
Message-ID: <89179.c636727627@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179#issuecomment-636727627
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me, there are 2 ways to install sway with home-manager:

- Use home-manager to manage only the sway config files. In this case, the changes in this PR are needed. (or alternatively add an option to home-manager's module to install sway optionally) 

- Manage sway only with home-manager. I don't like this options too much, because to me it looks like a duplication of effort between NixOS and home-manager, and also because I think it is easier to manage the integration between sway and a display manager in NixOS config. If you want to go this way, you don't need to do anything, since the default value for `programs.sway.enable` is false. But if anyways you want to install 2 sway versions, one with NixOS and one with home-manager, it should be possible if you have something like this in your NixOS config:
```nix
services.xserver.desktopManager.session = [
  {
    name = "home-manager";
    start = ''
      ${pkgs.runtimeShell} $HOME/.hm-session &
      waitPID=$!
    '';
  }
];
```
and this in your home-manager config:
```nix
xsession.enable = true;
xsession.scriptPath = ".hm-session";
xsession.windowManager.command = mySwayPackage;
```
2 notes: `services.xserver.desktopManager.session` doesn't generate wayland sessions, but it should be an easy fix, and `mySwayPackage` refers to the same sway package you define in `wayland.windowmanager.sway.package` option. 


@alexarice To my understanding, systemd is not involve in this, I don't have any suggestions to improve the systemd part, it looks good to me :)
I'll try to clarify the issue with an example, let's say you have this config in you NixOS `configuration.nix`:
```nix
programs.sway = {
     enable = true;
     extraSessionCommands =
       ''
       export MYVAR=nixos
       '';
};
```
and this on your home-manager config:
```nix
wayland.windowmanager.sway = {
     enable = true;
     extraSessionCommands =
       ''
       export MYVAR=home-manager
       '';
};
```
after login, `MYVAR` value will be `home-manager`. As long as you mix NixOS and home-manger sway options, it is not possible to start the NixOS sway version from a display manager
