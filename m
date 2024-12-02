From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tzupdate: timezone is not available on your operating system
Date: Mon, 02 Dec 2024 12:46:00 +0000
Message-ID: <127984.c2511448325@nixpkgs.nixlore.dev>
In-Reply-To: <127984@nixpkgs.nixlore.dev>
References: <127984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127984#issuecomment-2511448325
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I don’t know why `services.tzupdate` is better than having a `programs.tzupdate`

I also have a systemd timer:

```nix
    systemd.timers.tzupdate = {
      timerConfig = {
        OnStartupSec = "30s";
        OnCalendar = "hourly";
        Persistent = true;
      };
      wantedBy = [ "timers.target" ];
    };
```
