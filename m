From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetch-cargo-tarball: allow use index mirror
Date: Sat, 17 Sep 2022 16:26:10 +0000
Message-ID: <178964.c1250099852@nixpkgs.nixlore.dev>
In-Reply-To: <178964@nixpkgs.nixlore.dev>
References: <178964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178964#issuecomment-1250099852
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged since this is strictly better than the status quo, but an idea for follow-up: rather than relying on users to set the impure env var `NIX_CRATES_INDEX` manually, it'd be nice to have integration with `mirrors.nix` to pass this, the way we do for fetchurl.  That gives a more seamlessly automated experience.

https://github.com/NixOS/nixpkgs/blob/24f160cfcde277bcc61abe8a5f89f1e807bdc67f/pkgs/build-support/fetchurl/mirrors.nix

It'd be really nice to have a variable in here `cargoCratesMirrors` or something, with the default just being the 1 true canonical value, and have the cargo fetcher read it from `mirrors.nix`.  Then in your nixpkgs branch you check-in another mirror to this list and the rest "just works", since the fetcher reads this and sets it in an impure env var automatically.
