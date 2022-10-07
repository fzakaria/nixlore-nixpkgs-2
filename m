From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Fri, 07 Oct 2022 13:40:51 +0000
Message-ID: <194207.c1271609837@nixpkgs.nixlore.dev>
In-Reply-To: <194207@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#issuecomment-1271609837
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * We cannot use `lazyAttrsOf raw`

I agree `raw` is a bit excessive, but I'd rather have something unsupported than something that's subtly broken by default. We can't just assume that any attrset can be merged, because we have no idea what it is supposed to mean.
The real solution is to declare more options. That way both `merge` and the user (docs) know what's supposed to happen.

> problem with `packageOverrides` which can only defined once unless the module system "decides" how it will be merged together. Would it be okay to you to implement it (with tests) in `pkgs/top-level/config.nix` or do you have a nicer idea?

We should have a type for overlays. That'd be something worth testing.
It could be quite fancy and report ambiguities, but let's start with a simple implementation instead.
