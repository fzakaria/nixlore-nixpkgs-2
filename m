From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Fri, 23 Jun 2023 16:28:55 +0000
Message-ID: <212930.c1604519785@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1604519785
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs If we use NIX_BUILD_TOP, does this mean that we'll run out of memory and space on large torrents?

If `$NIX_BUILD_TOP` can't hold the downloaded artifact then any derivation which uses this fetcher as its `src` will fail in the `unpackPhase` anyways.

I mean if you're really worried you can add a boolean to download directly into `/nix/store`, but that really ought to be off-by-default.
