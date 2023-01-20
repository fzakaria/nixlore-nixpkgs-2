From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't include drvs in disallowedRefs as build-time deps.
Date: Fri, 20 Jan 2023 22:17:59 +0000
Message-ID: <211783.c1399019366@nixpkgs.nixlore.dev>
In-Reply-To: <211783@nixpkgs.nixlore.dev>
References: <211783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211783#issuecomment-1399019366
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi, agreed. Apparently there was [an issue for nix already](https://github.com/NixOS/nix/issues/4629), but it got dismissed as not a bug, even though I think that the current behaviour is definitely surprising and unproductive and I don't think we should expect people to understand this intricacy and know about `builtins.unsafeDiscardStringContext`.

Good find! Worth adding a link to to the comment around `builtins.unsafeDiscardStringContext`?

> Regarding CA derivations, I must admit that I did not look into them enough to know how this would work in that case.

I think it's OK to ignore it for now. We can always conditionally restore it back.
