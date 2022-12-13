From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 11:18:59 +0000
Message-ID: <205190.c1348240469@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#issuecomment-1348240469
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix is not a suitable language for complex string manipulation, since it's way too slow for that.

This is about first making it work. As @infinisil already said, if it turns out to be too slow, we can still make it fast by including it in the Nix language.

> Also, I would suggest doing this as a flake first.

There is enough interest and capacity to add this in the standard library maintain it for a reasonable amount of time. It's much less useful and practically impossible to discover outside of Nixpkgs.

Also, the goal of this PR is to clear the ground for [source combinators](https://github.com/NixOS/nixpkgs/pull/112083) which also has multiple interested parties waiting for it to land.

> But once it's in the standard library, we're stuck with it forever.

That's not completely true. We can have breaking changes with sufficient grace periods. Nixpkgs is easy to pin for consumers (as opposed to Nix), and can be refactored internally. The Nixpkgs Architecture Team discussed strategies for handling compatibility multiple times now.

Also, of all things, this design should rather be in the standard library as opposed to some other quite random-sounding functions which are already in there.
