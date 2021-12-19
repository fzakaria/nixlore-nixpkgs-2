From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: reload the daemon when configuration changed
Date: Sun, 19 Dec 2021 10:41:52 +0000
Message-ID: <151241.rc771930367@nixpkgs.nixlore.dev>
In-Reply-To: <151241.rc771871657@nixpkgs.nixlore.dev>
References: <151241@nixpkgs.nixlore.dev> <151241.rc771871657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151241#discussion_r771930367
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -238,20 +238,38 @@ in {
> [...]
> +        ln -s /etc/home-assitant/ui-lovelace.yaml "${cfg.configDir}/ui-lovelace.yaml"
>        '');
> +
> +      restartTriggers = [
> +        configFile
> +        lovelaceConfigFile
> +      ];
> +      reloadIfChanged = true;

Until #49528 is properly fixed there is actually a workaround we are using downstream. It's ugly but works and it doesn't add security implications.
Just add a second service that reloads the main service and give the reload service the restart triggers. Then don't give the main service `restartIfChanged=true`

I have included parts of our exim module as an example:

exim module
```nix
{
  systemd.services.exim-reload = {
    description = "Exim config reload";
    wantedBy = [ "multi-user.target" ];
    stopIfChanged = false;

    restartTriggers = [ config.environment.etc."exim.conf".source ];

    script = ''
      # Ensure the unit is already active
      ${config.systemd.package}/bin/systemctl is-active exim.service >/dev/null || exit 0
      ${config.systemd.package}/bin/systemctl reload-or-restart exim.service
    '';

    sandbox = 2;
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      User = "exim";
      Group = "exim";
      SystemCallFilter = "@system-service";
    };

    apparmor = {
      enable = true;
      extraConfig = ''
        /run/dbus/system_bus_socket rw,
      '';
    };
  };

  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id == "org.freedesktop.systemd1.manage-units" &&
        action.lookup("unit") == "exim.service" &&
        action.lookup("verb") == "reload-or-restart" &&
        subject.user == "exim") {
          return polkit.Result.YES;
      }
    });
  '';
}
```
