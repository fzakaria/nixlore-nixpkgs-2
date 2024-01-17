From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `~/.xsession` unless some other session type is explicitly enabled in `configuration.nix`
Date: Wed, 17 Jan 2024 07:35:55 +0000
Message-ID: <177555.c1895240117@nixpkgs.nixlore.dev>
In-Reply-To: <177555@nixpkgs.nixlore.dev>
References: <177555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177555#issuecomment-1895240117
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use:

```nix
{ pkgs, lib, ... }:

{
  services.xserver.displayManager = {
    autoLogin.user = "zeorin";
    # https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1201697954
    sessionCommands = ''
        ${
          lib.getBin pkgs.dbus
        }/bin/dbus-update-activation-environment --systemd --all
      '';
    # We need to create at least one session for auto login to work
    session = [{
      name = "xsession";
      manage = "desktop";
      start = ''
          ${pkgs.runtimeShell} $HOME/.xsession &
          waitPID=$!
        '';
    }];
  };
}
```
