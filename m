From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107-ghc923: patch haddock to generate correct source links
Date: Mon, 20 Jun 2022 21:44:07 +0000
Message-ID: <177948.c1160869863@nixpkgs.nixlore.dev>
In-Reply-To: <177948@nixpkgs.nixlore.dev>
References: <177948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177948#issuecomment-1160869863
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback.

Here is an example of the issue it fixes (package picked because it has few deps):

```
$ nix-build -A haskellPackages.hscolour.doc
/nix/store/2h9kw29hmaw6qfksl5y434wmhxiz4x8d-hscolour-1.24.4-doc

$ firefox result-doc/share/doc/hscolour-1.24.4/html/src/Language.Haskell.HsColour.General.html
```

Then click on "Eq" in one of the constraints. The link will not resolve correctly without the patch, because haddock was generating urls like `../file:///nix/store/gjrx6ps8xpqf983qcp69smdqal9ydk81-ghc-9.0.2-doc/share/doc/ghc/html/libraries/ghc-prim-0.7.0/src`, which are missing any file name for the appropriate module, and also begin with `../`. This makes haddock hyperlinked source browsing very annoying, especially in libraries further up the stack that integrate heavily with other libraries.

I fixed the URL generation bug above with this patch. There are still other remaining hyperlinking bugs in Haddock, for instance https://github.com/haskell/haddock/issues/1498, but I think the bug this patch fixes is one of the bugs most hampering the usefulness of the hyperlinked sources feature (besides base not having hyperlinked sources, which is now fixed).

It's totally fine if it's not worth patching nixpkgs to fix this, but it significantly hampers the usefulness of the source hyperlinking feature that very many of the links are broken.
