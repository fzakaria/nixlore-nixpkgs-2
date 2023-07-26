From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcl: can't find tzdata
Date: Wed, 26 Jul 2023 18:45:23 +0000
Message-ID: <243831.c1652318278@nixpkgs.nixlore.dev>
In-Reply-To: <243831@nixpkgs.nixlore.dev>
References: <243831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243831#issuecomment-1652318278
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right. I think we're talking about different issues here. For a package built with Nix this makes absolute sense, but in a NixOS system software that _isn't_ built by Nix should be able to rely on `zoneinfo` existing in a standard location.

Yes, that's a different issue (and probably beyond the scope of this thread?). 

I think that this is a minor obstacle to running binaries on NixOS, all things considered. `buildFHSUserEnv` puts zoneinfo in the FHS-defined location (`/usr/share/zoneinfo/`) if you include `tzdata` in `targetPkgs`, but doing this by default in NixOS rather masks the kind of issue I was talking about earlier. Same as the other FHS dirs.
