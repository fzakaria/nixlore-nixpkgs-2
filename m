From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: allow building with experimental wow64 mode
Date: Tue, 27 Jun 2023 09:31:50 +0000
Message-ID: <240057.c1609134139@nixpkgs.nixlore.dev>
In-Reply-To: <240057@nixpkgs.nixlore.dev>
References: <240057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240057#issuecomment-1609134139
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that, in the future, there should be a bit of a cleanup of Wine derivations.
After this PR, there will be:
- 4 forks to build from (stable, unstable, staging, wayland)
- 4 ways to build them (32 only, 64 only, wow, wow64)
- 2 feature sets (base, full)

There are a bit too many of them. With all these combinations, I could make a drinking game joke.

---

The first thing I think that can be axed is 64 bit only: the only disadvantage it has over wow is its derivation size. This should be much less of a problem with wow64 since it doesn't need 32 bit dependencies.

Next, why explicitly separate `winePackages` and `wineWowPackages`, when it could just be
- `pkgs.winePackages.branch` for wow[^1]
- `pkgsi686Linux.winePackages.branch` for 32 only

And finally, when wow64 won't be experimental anymore, it will replace wow, which will be axed. (With `pkgsi686Linux.winePackages.branch` and `pkgsi686Linux.wineWow64Packages.branch` being equivalent in the meantime)

That's just my opinion, though.

[^1]: By the way, every other distro defaults to having the package named `wine` being built as wow. I think it's confusing for a NixOS user to use the package named `wine` and wonder why 64 bit applications don't work.
