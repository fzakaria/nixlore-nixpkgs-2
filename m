From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mastodon: not working 'tootctl media remove' in cron
Date: Mon, 15 Mar 2021 15:35:10 +0000
Message-ID: <116418.c799517120@nixpkgs.nixlore.dev>
In-Reply-To: <116418@nixpkgs.nixlore.dev>
References: <116418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116418#issuecomment-799517120
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cron does weird stuff. You might want to try something like this:

```nix
{ config, pkgs, lib, ... }: {

  systemd.services.mastodon-media-prune =
    let
      cfg = config.services.mastodon;
    in
    {
      description = "Mastodon media prune";
      environment = lib.filterAttrs (n: _: n != "PATH") config.systemd.services.mastodon-web.environment;
      serviceConfig = {
        Type = "oneshot";
        # Remove remote media attachments older than one month.
        ExecStart = "${cfg.package}/bin/tootctl media remove --days=30";
        User = cfg.user;
        Group = cfg.group;
        EnvironmentFile = "/var/lib/mastodon/.secrets_env";
        PrivateTmp = true;
      };
    };

  systemd.timers.mastodon-media-prune = {
    description = "Mastodon media prune";
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "*-*-* 00:00:00"; # every day
      Unit = "mastodon-media-prune.service";
      AccuracySec = "60s";
    };
  };

}
```

We probably should include this into the Mastodon NixOS module.
