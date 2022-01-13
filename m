From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Thu, 13 Jan 2022 20:29:23 +0000
Message-ID: <154928.c1012491649@nixpkgs.nixlore.dev>
In-Reply-To: <154928@nixpkgs.nixlore.dev>
References: <154928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154928#issuecomment-1012491649
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I can confirm this fixes the issue with `DynamicUser` services on switch!

Before:
```
restarting the following units: ddclient.timer, home-manager-arc.service, home-manager-root.service, polkit.service
starting the following units: accounts-daemon.service, nscd.service
warning: the following units failed: ddclient.service
...
3jifr0sab601i8l2ka07c2c2cak5csg2-ddclient-prestart[430095]: install: invalid user ‘ddclient’
```

After:
```
starting nscd
restarting the following units: ddclient.timer, home-manager-arc.service, home-manager-root.service, polkit.service
starting the following units: accounts-daemon.service
```
