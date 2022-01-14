From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Use `fetchFromGitHub` instead of `fetchurl`.
Date: Fri, 14 Jan 2022 15:28:25 +0000
Message-ID: <155012.c1013224033@nixpkgs.nixlore.dev>
In-Reply-To: <155012@nixpkgs.nixlore.dev>
References: <155012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155012#issuecomment-1013224033
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * Could you explain what is the purpose of this change. (And also in the commit message.)
> 
> I though it would be cleaner to use `fetchFromGitHub` than fetching a single url from php.net. It makes sense to me to download sources from Github.

I don't see such a necessity.
First, Github is not something so special to be put on a higher priority than other possible source repositories.

Second, `fetchurl` is simpler and more intuitive than `fetchFromGitHub` and the other fetchers. It should be used always when possible, or at least you should have a strong reason to prefer other fetchers than `fetchurl`.

Third, and related with second, the Github sources are not necessarily exactly the same as the tarballed ones. Sometimes the upstream project runs a prepare-for-release script before generating the release tarball (something like run autoconf and automake to generate the configure script).
Just look at the various occurrences of `autoreconfHook + fetchFromGitHub` in Nixpkgs.

Fourth, and expanding the third, if the upstream project provides their own links instead of relying on Github automated facilities, I think we should follow them in that regard. Until proven otherwise, we should trust them.

> 
> Also, I would like to provide `snapshot` builds (relates to [fossar/nix-phps#35](https://github.com/fossar/nix-phps/issues/35)), so I though this would be a first step towards it (_even if we are not there yet!_)
>

What about an [overlay](https://nixos.wiki/wiki/Overlays) outside Nixpkgs?
