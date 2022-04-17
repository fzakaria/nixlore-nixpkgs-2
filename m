From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: 0.19.0 -> 0.20.1
Date: Sun, 17 Apr 2022 03:43:24 +0000
Message-ID: <168781.c1100796719@nixpkgs.nixlore.dev>
In-Reply-To: <168781@nixpkgs.nixlore.dev>
References: <168781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168781#issuecomment-1100796719
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In a previous upgrade I had trouble getting the SRI hash. `nix hash` seems to only do SHA256. IIRC running `nix-build` with a bogus SRI hash dumped the correct hexadecimal SHA256 instead of the base64-encoded SRI.

`nix to-sri --type sha256 <SHA256>` seems to convert it just fine.

>
> The nixpkgs manual's rust section says:
> > cargoHash256 is used for traditional Nix SHA-256 hashes... cargoHash should instead be used for [SRI](https://www.w3.org/TR/SRI/) hashes.
>
> and the section on fetchFromGithub:
> > Again, other hash algorithms are also available but sha256 is currently preferred.
>
> So for fetchFromGithub it's not clear if there is a `hash` attribute.
>
> I think we should use plain sha256 for ease of use right now, but if SRI is The Way, let's change to the `hash` attributes?
>

I use [nix-update](https://github.com/Mic92/nix-update) to generate these PRs which uses SRI so I'm inclined to believe it is the recommended way and we should stick with it.

I'm not sure what's up with the `hash` and `cargoHash` attributes but what's in the PR correctly breaks when you use a wrong hash anywhere.
