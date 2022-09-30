From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Fri, 30 Sep 2022 19:12:53 +0000
Message-ID: <193296.c1263925973@nixpkgs.nixlore.dev>
In-Reply-To: <193296@nixpkgs.nixlore.dev>
References: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1263925973
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#191171 indeed [broke my whole CI system implementation](https://github.com/arcnmx/nixexprs/actions) with "infinite recursion" errors yeah :disappointed: 

> As far as I can see, it is used nowhere in nixpkgs and also undocumented. I am therefore inclined to remove it.

Please don't without at least offering a way to get equivalent functionality. You can find some discussion on [an old related issue](https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-357531426) if you want some context. It's my opinion that `checkMetaRecursively` should be the default behaviour, and I believe it only isn't due to performance reasons. I do also consider it a bit of a longstanding nixpkgs bug that this isn't the default behaviour, because if a package transiently depends on something unfree or `meta.broken`, evaluating it will `throw` an error even though `package.meta.available == true`.

If this is removed, `builtins.tryEval` may be the only remaining option and I consider that to be a poor hacky solution.
