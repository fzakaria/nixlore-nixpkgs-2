From: "SkyLeite" <SkyLeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcl: can't find tzdata
Date: Wed, 26 Jul 2023 16:22:11 +0000
Message-ID: <243831.c1652135118@nixpkgs.nixlore.dev>
In-Reply-To: <243831@nixpkgs.nixlore.dev>
References: <243831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243831#issuecomment-1652135118
X-GitHub-Login: SkyLeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I feel like symlinking `/etc/zoneinfo` to `/usr/share/zoneinfo` by default makes sense
> 
> I think that a deterministic program built and run within a single nixpkgs checkin should return the same result, regardless of environment. That means we should not have dependencies on out-of-store paths.
> 
> Grepping for zoneinfo in nixpkgs shows that most ecosystems substitute with the tzdata package, not `/etc/zoneinfo`.

Right. I think we're talking about different issues here. For a package built with Nix this makes absolute sense, but in a NixOS system software that _isn't_ built by Nix should be able to rely on `zoneinfo` existing in a standard location. 

Since NixOS already places that in `/etc/zoneinfo`, it seems to me that also symlinking it to a standard location makes sense since this is a pattern NixOS already follows (for example, `/bin/sh` being a symlink to a path in the store).

In fact, even `/etc/zoneinfo` itself is a symlink to `/etc/static/zoneinfo` which in turn is a symlink to a path in the store.
