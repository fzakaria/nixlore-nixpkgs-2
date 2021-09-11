From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create maddy nixos module
Date: Sat, 11 Sep 2021 09:05:12 +0000
Message-ID: <133256.c917371977@nixpkgs.nixlore.dev>
In-Reply-To: <133256@nixpkgs.nixlore.dev>
References: <133256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133256#issuecomment-917371977
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd.packages = [ pkgs.maddy ];
> systemd.services.maddy.wantedBy = [ "multi-user.target" ];

Have you tried this? Somehow it doesn't work for me:
```
systemctl status maddy
● maddy.service
     Loaded: bad-setting (Reason: Unit maddy.service has a bad unit file setting.)
     Active: inactive (dead)

Sep 11 11:03:59 tuxzentrale systemd[1]: maddy.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
Sep 11 11:03:59 tuxzentrale systemd[1]: maddy.service: Cannot add dependency job, ignoring: Unit maddy.service has a bad unit file setting.
```
