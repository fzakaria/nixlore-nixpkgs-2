From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow load libnss tcb module
Date: Sat, 24 Dec 2022 19:40:02 +0000
Message-ID: <207547.c1364576088@nixpkgs.nixlore.dev>
In-Reply-To: <207547@nixpkgs.nixlore.dev>
References: <207547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207547#issuecomment-1364576088
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you provide a more complete example, like a VM test?

I did not write a test, I use the draft patch - https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1339020749

> Where is this message coming from?

This warning occurs after a rebuild system:
```
building Nix...
building the system configuration...
stopping the following units: resolvconf.service
NOT restarting the following changed units: systemd-fsck@dev-disk-by\x2duuid-1A15\x2dEF77.service
activating the configuration...
reviving group 'nscd' with GID 996
reviving user 'nscd' with UID 997
setting up /etc...
reloading user units for user...
su: Insufficient credentials to access authentication data
(Ignored)
setting up tmpfiles
reloading the following units: dbus.service
starting the following units: resolvconf.service
the following new units were started: nscd.service, nss-lookup.target, nss-user-lookup.target
```
