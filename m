From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Thu, 19 May 2022 22:36:57 +0000
Message-ID: <173568.c1132270230@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1132270230
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This check indeed isn't done like this, because it's too strict. Here's an example of where it breaks:

Is there a more minimal example?  Perhaps that doesn't use NixOS modules?

I run an entirely nixpkgs-built userspace but do not use NixOS, so I've never dug into NixOS modules.

It seems weird that nixpkgs isn't allowed to check its `meta` sets properly because of something in a downstream user of nixpkgs (NixOS).

The error message produced by `nix-instantiate --eval --strict` seems totally justified to me.  After all, `{ _type = "if"; ... }` is an attrset, not a string.

> That doesn't seem that hard to work around:
> 
> ```nix
>       check = v: isList v && all (e: elemType.check e || e ? _type ) v;
> ```

Thanks, I have included this in the latest push.
