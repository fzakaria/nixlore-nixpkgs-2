From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Tue, 12 Jan 2021 04:18:45 +0000
Message-ID: <101864.c758386868@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-758386868
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to make some progress using your (@domust) fork as an overlay with some additional modifications:

* Add to `installPhase`:
```
mv $out/usr/* $out
rmdir $out/usr
```
* Remove accordingly the `usr/`s in `fixupPhase`
* Add a `nordvpn` group as referenced in the socket
```
users.groups.nordvpn = {};
```

The first two are due to Nix in general (as well as your service) assuming that `bin/` and `sbin/` belong in `$out` rather than `$out/usr`.

With these modifications, the CLI tool and service run, but the next obstacle to solve would be `nordvpnd` looking for the files in `/var/lib/nordvpn`, which fails as they are located in `/nix/store/${hash}-nordvpn-3.8.9/var/lib/nordvpn` instead—I'll check back in if I make progress on that front.
