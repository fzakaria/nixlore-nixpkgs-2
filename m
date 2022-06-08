From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/localtimed: hopefully fix geoclue
Date: Wed, 08 Jun 2022 13:30:23 +0000
Message-ID: <175831.c1149919310@nixpkgs.nixlore.dev>
In-Reply-To: <175831@nixpkgs.nixlore.dev>
References: <175831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175831#issuecomment-1149919310
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is related, but after updating, and adding the bespoken `d` :-), the localtime service fails to start with
```
Jun 08 15:25:15 schwarzbaer systemd[1]: Started Timezone Updater Daemon.
Jun 08 15:25:20 schwarzbaer localtimed[991]: 2022/06/08 15:25:20 Failed to start GeoClue2 Client: 'localtimed' disallowed, no agent for UID 62714
Jun 08 15:25:20 schwarzbaer systemd[1]: localtime.service: Main process exited, code=exited, status=1/FAILURE
Jun 08 15:25:20 schwarzbaer systemd[1]: localtime.service: Failed with result 'exit-code
```

The reason may be that I am using
```
  services.geoclue2.enable = true;
```
in my system configuration, and
```
  services.redshift.enable = true;
  services.redshift.provider = "geoclue2";
```
in my user configuration with Home Manager.
