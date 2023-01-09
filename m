From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: optimize exitHook
Date: Mon, 09 Jan 2023 20:43:54 +0000
Message-ID: <209506.c1376290766@nixpkgs.nixlore.dev>
In-Reply-To: <209506@nixpkgs.nixlore.dev>
References: <209506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209506#issuecomment-1376290766
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative could be something like this:
```nix
let daemons = with config.services;
     lib.optional chrony.enable "chrony"
  ++ lib.optional ntp.enable "ntpd"
  ++ lib.optional openntpd.enable "openntpd";
in
pkgs.writeText "dhcpcd.exit-hook" ''
  if [ "$reason" = BOUND -o "$reason" = REBOOT ]; then
    # Restart ntpd. We need to restart it to make sure that it will actually do something:
    # if ntpd cannot resolve the server hostnames in its config file, then it will never do
    # anything ever again ("couldn't resolve ..., giving up on it"), so we silently lose
    # time synchronisation. This also applies to openntpd.
    for daemon in ${toString daemons}; do
      systemctl try-reload-or-restart "$daemon".service
    done
  fi

  ${cfg.runHook}
''
```
