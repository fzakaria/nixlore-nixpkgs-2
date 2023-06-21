From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Wed, 21 Jun 2023 04:47:54 +0000
Message-ID: <238331.c1600066095@nixpkgs.nixlore.dev>
In-Reply-To: <238331@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#issuecomment-1600066095
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Construction is more accurate, it's not like it compares anything except pointers…

It should be possible to give semantics to a language which are independent of implementation details like pointers.  Obviously I've failed to do that, but I won't stop trying :smile:

> Have we considered the alternative of disabling `==` equality altogether?

I would love to do that but I don't think it's possible in Nix.

You can add an attribute whose value is `throw config` to prevent direct equality tests, but as soon as the user buries a platform inside some other attrset [Nix goes right back to pointer equality](https://code.tvl.fyi/tree/tvix/docs/value-pointer-equality.md#n116).  So you're still relying on Nix's weird function-equality -- it's just less obvious that you're relying on it.
