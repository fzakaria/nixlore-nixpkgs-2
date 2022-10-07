From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [nothing to see here] lib: Add functionInfo
Date: Fri, 07 Oct 2022 22:02:20 +0000
Message-ID: <194992.c1272118987@nixpkgs.nixlore.dev>
In-Reply-To: <194992@nixpkgs.nixlore.dev>
References: <194992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194992#issuecomment-1272118987
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`argumentName` doesn't seem useful.

`ellipsis : bool` is slightly more useful, but I don't think it leads to an improvement. `lazyFunction` does have a "problem" with `...`, which is that those don't end up in the `@` param. However, we simply can't put anything in `...` without figuring out the attribute names of the argument. Something like the lazy attribute names thing you've worked on might help, if `mapAttrs (k: v: arg.${k}) getArgs // arg` has the right behavior in such an implementation of lazy attribute names.

Interesting PR... :D
