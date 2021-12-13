From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package requests: wingpanel indicator ayatana
Date: Mon, 13 Dec 2021 13:42:05 +0000
Message-ID: <144045.c992487775@nixpkgs.nixlore.dev>
In-Reply-To: <144045@nixpkgs.nixlore.dev>
References: <144045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144045#issuecomment-992487775
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build it and make it work (see below screenshot for fcitx5 indicator).

https://user-images.githubusercontent.com/20080233/145818508-fa944af7-d01a-4d54-9ddc-fed776ad1469.png

To add the indicator to wingpanel, you may want to add the package to [`services.xserver.desktopManager.pantheon.extraWingpanelIndicators`](https://nixos.org/manual/nixos/unstable/options.html#opt-services.xserver.desktopManager.pantheon.extraWingpanelIndicators).

Following https://github.com/lafydev/wingpanel-indicator-ayatana#easy-install-user-only you will need indicator-application-gtk3 autostart to actually make this work. One way to do this is
```nix
{
  environment.pathsToLink = [ "/libexec" ];
  environment.systemPackages = with pkgs; [ indicator-application-gtk3 ];
}
```
And add `/run/current-system/sw/libexec/indicator-application/indicator-application-service` to startup and reboot, and things should work.

https://user-images.githubusercontent.com/20080233/145821274-938a50a8-268b-4353-bbe0-42eb023c9905.png

Also adding a systemd user service should work too, should be something like
```nix
{
  services.xserver.desktopManager.pantheon.extraWingpanelIndicators = with pkgs; [ wingpanel-indicator-ayatana ];

  systemd.user.services.indicatorapp = {
    description = "indicator-application-gtk3";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.indicator-application-gtk3}/libexec/indicator-application/indicator-application-service";
    };
  };
}
```
*(Edited to fix various stupid mistakes)*
