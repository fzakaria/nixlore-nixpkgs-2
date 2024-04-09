From: "korfuri" <korfuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.restic systemd service does not wait for network
Date: Tue, 09 Apr 2024 09:20:56 +0000
Message-ID: <196547.c2044540904@nixpkgs.nixlore.dev>
In-Reply-To: <196547@nixpkgs.nixlore.dev>
References: <196547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196547#issuecomment-2044540904
X-GitHub-Login: korfuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out since 2019, oneshot services support `Restart=on-failure`. This does not solve the title of the issue here, but it's a decent enough workaround for my needs. I just add:

```nix
   systemd.services."restic-backups-to-GCS" ={
      serviceConfig = {
        Restart = "on-failure";
        RestartSec = "60s";
      };
      unitConfig = {
        StartLimitIntervalSec = 3600;
        StartLimitBurst = 15;
      };
    };
```

This means the restic unit will start at some point after network-online.target is reached and it may still fail for any number of reasons, but it will now retry every minute for 15 minutes. This is enough for my main use-case of "laptop booted but is not connected to Wifi yet".
