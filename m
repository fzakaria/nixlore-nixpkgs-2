From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Wed, 09 Sep 2020 16:31:37 +0000
Message-ID: <97553.c689676509@nixpkgs.nixlore.dev>
In-Reply-To: <97553@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#issuecomment-689676509
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I'm using [mpdas](https://github.com/hrkfdn/mpdas) which is a similar daemon, in my personal config for a while now, with both https://github.com/NixOS/nixpkgs/pull/95599 in my nixpkgs fork and this:

```nix
    systemd.services.mpdas = {
      description = "Music Player Daemon Scrobbler (mpdas)";
      bindsTo = ["mpd.service"];
      wantedBy = [ "multi-user.target" ];
      unitConfig = {
        RequiresMountsFor = "/var/lib/mpd";
      };
      # workaround for https://github.com/hrkfdn/mpdas/issues/58 
      environment.HOME = "/";
      serviceConfig = {
        User = "mpd";
        # That file's format is configured here:
        # https://github.com/hrkfdn/mpdas/tree/master#configuration
        ExecStart = "${pkgs.mpdas}/bin/mpdas -c /etc/mpdasrc";
        # A little bit more complicated then mpd's prestart script because it
        # has to parse the mpd conf file format
        ExecStartPre = pkgs.writeScript "mpdas-start-pre" ''
          #!${pkgs.runtimeShell}
          set -euo pipefail
          password=$(${pkgs.gawk}/bin/awk -F'[@"]' '$1 == "password " {print $2}' /var/lib/secrets/mpd.conf)
          echo "mpdpassword = $password" > /etc/mpdasrc
          cat /var/lib/secrets/mpdas.conf >> /etc/mpdasrc
        '';
        Type = "simple";
      };
    };
    environment.etc."mpdasrc" = {
      mode = "0660";
      group = "transmission";
      user = "mpd";
      text = ''
      '';
    };
```

Where `/var/lib/secrets/mpdas.conf` is where I keep my librefm password and username.
