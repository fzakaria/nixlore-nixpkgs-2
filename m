From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Thu, 19 May 2022 10:08:19 +0000
Message-ID: <173568.c1131500670@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1131500670
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This check indeed isn't done like this, because it's too strict. Here's an example of where it breaks:

That doesn't seem that hard to work around:
```nix
      check = v: isList v && all (e: elemType.check e || e ? _type ) v;
```

Of course it's not perfect but it's [*better*](https://github.com/NixOS/nixpkgs/pull/157455#issuecomment-1031842885), though ideally it'd be done after we [`{pushDown,discharge}Properties`](https://github.com/nixos/nixpkgs/blob/1cedbc62d07947db9e4bf9e5be5af69575efc216/lib/modules.nix#L812-L845). It looks like we can't easily move the checking around though and making it work would probably require two stages of checks which sounds overly complex, but just food for thought.

> 
> I'm a bit surprised that no test in `lib/tests/modules.sh` catches that. There should probably be one for this.

+1
