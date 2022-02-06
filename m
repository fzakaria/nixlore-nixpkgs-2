From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With nix options changes, first substituter is always cache.nixos.org
Date: Sun, 06 Feb 2022 15:52:35 +0000
Message-ID: <158356.c1030859958@nixpkgs.nixlore.dev>
In-Reply-To: <158356@nixpkgs.nixlore.dev>
References: <158356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158356#issuecomment-1030859958
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The order of cache queries is actually determined by a metadata file served by the caches.
That's what the priority number is for.

```
$ curl https://cache.nixos.org/nix-cache-info
StoreDir: /nix/store
WantMassQuery: 1
Priority: 40
```

I suppose this will only affect you if the caches have an equal priority number.

> It seems https://cache.nixos.org is always merged first in the list, it should be merged after the user defined value.

This can be achieved by putting a `lib.mkOrder` on the `cache.nixos.org` definition, or `mkBefore` on your own definitions.
Or use the priority number.

cc @domenkozar fyi
