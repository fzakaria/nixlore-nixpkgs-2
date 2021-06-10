From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can Systemd 247 "credentials" logic solve secret management for us?
Date: Thu, 10 Jun 2021 12:23:31 +0000
Message-ID: <102397.c858574881@nixpkgs.nixlore.dev>
In-Reply-To: <102397@nixpkgs.nixlore.dev>
References: <102397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102397#issuecomment-858574881
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just to give a summary of what happened.
> It seems that the loadCredential feature doesn't work with systemd 247, but people have reported that it's fixed with 248. There is a PR pending that updates to systemd 248 #123476
> 
> Please correct me, If you feel I misunderstood something.

At least with current systemd in unstable (systemd-247.6), It doesn't seem to be broken anymore.

I created `/run/secrets/foo` in a directory only readable by root, and am able to pass this down to a restricted, `DynamicUser`:

```
root@tp:/run/secrets|⇒  systemd-run -p Type=oneshot -p DynamicUser=yes -p User=test -p LoadCredential=foo:/run/secrets/foo -t /bin/sh
Running as unit: run-u715.service
Press ^] three times within 1s to disconnect TTY.
sh-4.4$ /run/current-system/sw/bin/env   
LANG=en_US.UTF-8
INVOCATION_ID=a368227532684b0ea1ed234df7bee687
USER=test
PWD=/
TERM=xterm-256color
SHLVL=1
LOGNAME=test
PATH=/nix/store/ss3pnkjknb8bc9ljdyy9wn00n0y7bxhp-systemd-247.6/bin/
CREDENTIALS_DIRECTORY=/run/credentials/run-u715.service
_=/run/current-system/sw/bin/env
sh-4.4$ /run/current-system/sw/bin/cat /run/credentials/run-u715.service/foo
bar
```
