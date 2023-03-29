From: "Hexadecimaaal" <Hexadecimaaal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma: Keyboard does not work with Wayland
Date: Wed, 29 Mar 2023 11:03:20 +0000
Message-ID: <223074.c1488388389@nixpkgs.nixlore.dev>
In-Reply-To: <223074@nixpkgs.nixlore.dev>
References: <223074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223074#issuecomment-1488388389
X-GitHub-Login: Hexadecimaaal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, it just struck me and I stopped my xkeysnail mapping service and the keyboard works now. Sorry for the confusion. My config reads:

Details
```nix
{
  environment.systemPackages = [ pkgs.xkeysnail ];

  systemd.user.services."xkeysnail" = {
    description = "xkeysnail daemon";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStartPre= "-${pkgs.xorg.xhost}/bin/xhost +SI:localuser:root";
      ExecStart = "${pkgs.xkeysnail}/bin/xkeysnail --quiet --watch ${./config.py}";
      RestartSec = "5";
      Restart = "always";
    };
  };
}
```
and this seems to be broken silently after the upgrade. This is probably unrelated to the original issue.
