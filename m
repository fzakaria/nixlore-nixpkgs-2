From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Sun, 05 Jun 2022 10:49:20 +0000
Message-ID: <173568.c1146782615@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1146782615
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "nixpkgs can't typecheck its `meta` blocks because of something in nixos"

This isn't true. You could use `merge` and `deepSeq` to construct a strict check with the module system. `merge` was mentioned before, so I didn't discuss it in my comment until the mere reference at the end.

> which seems like a layering violation to me

I get the scare quotes, but the module system is actually an independent component, independent of NixOS. It's used in many places. The layering works out fine:
```
┌──────────────────────┐
│Configuration Managers│
└┬─┬─┬─────────────────┘
 │ │┌▽─────────────┐    
 │ ││Nixpkgs       │    
 │ │└┬───────────┬─┘    
 │┌▽─▽──────────┐│      
 ││Module System││      
 │└┬────────────┘│      
┌▽─▽─────────────▽┐     
│rest of lib      │     
└─────────────────┘     
```
where examples of configuration managers are NixOS, nix-darwin, home-manager.

> but I've learned to accept that some of those just aren't worth fixing.

Unless you like a challenge!

> I use "NixpkgsOS" rather than NixOS. Perhaps I lack perspective because of that.

I don't expect NixOS users (or even contributors I guess) to fully understand the importance of laziness in the module system either.
