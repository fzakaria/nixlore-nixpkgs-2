From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clamav: 0.103.5 -> 0.105.0
Date: Wed, 18 May 2022 19:43:58 +0000
Message-ID: <172851.c1130463588@nixpkgs.nixlore.dev>
In-Reply-To: <172851@nixpkgs.nixlore.dev>
References: <172851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172851#issuecomment-1130463588
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Between this and 9e1e3b288062abf37847307adeee17f3c8dddc42 I get a problem of
```
May 18 11:56:05 pc-nixos-a systemd[1]: Starting ClamAV daemon (clamd)...
May 18 11:56:05 pc-nixos-a systemd[1]: Started ClamAV daemon (clamd).
May 18 11:56:05 pc-nixos-a clamd[147557]: ERROR: Can't open/parse the config file /nix/store/q8ppba15a7qpxkm0xv1pbv86pyriw6w3-clamav-0.105.0/etc/clamd.conf
May 18 11:56:05 pc-nixos-a systemd[1]: clamav-daemon.service: Main process exited, code=exited, status=1/FAILURE
May 18 11:56:05 pc-nixos-a systemd[1]: clamav-daemon.service: Failed with result 'exit-code'.
```

Given 9e1e3b288062abf37847307adeee17f3c8dddc42 has in the commit log:

> Fixes console tools to work as expected as they require hardcoded config
> file locations.

I wonder if it is still appropriate, and we need `sysconfdir`, or alternatively we need `--config-file=${clamdConfigFile}` (and likewise for freshclam) in the NixOS service files.

EDIT: Given the following, I think we still need tye sysconfdir?

```
❯ clamdscan
ERROR: Can't parse clamd configuration file /nix/store/q8ppba15a7qpxkm0xv1pbv86pyriw6w3-clamav-0.105.0/etc/clamd.conf
```
