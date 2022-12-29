From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apcupsd: apcaccess does not respect config from services.apcupsd
Date: Thu, 29 Dec 2022 17:53:40 +0000
Message-ID: <208204.c1367492649@nixpkgs.nixlore.dev>
In-Reply-To: <208204@nixpkgs.nixlore.dev>
References: <208204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208204#issuecomment-1367492649
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know if we need to wrap all of `$out/bin/*` with `-f /path/to/apcupsd.conf`?

I think everything but `apcupsd` itself needs to be wrapped (so `apcaccess`, `apctest`, `apccontrol`), but I don't know about the latter 2 for sure, and will check when I'm back on my PC.

> I don't have a working APC UPS anymore.

Makes sense.

> I briefly looked into whether we can build apcupsd with `--sysconfdir=/etc`, but it wants to install stuff to sysconfdir at build time, which breaks the Nix model.

Yeah I thought about that too, figured it would do something like that.
It might be possible to apply a patch to change where it places things during build time/where it looks for a config, might look into that later.
