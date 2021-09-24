From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix doesn't use .npmrc settings
Date: Fri, 24 Sep 2021 17:17:51 +0000
Message-ID: <139227.c926794558@nixpkgs.nixlore.dev>
In-Reply-To: <139227@nixpkgs.nixlore.dev>
References: <139227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139227#issuecomment-926794558
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realise now my explanation wasn't super clear, sorry about that! :-)

yarn2nix without a yarn.nix will basically try to create a yarn.nix from the yarn.lock. It won't however respect the .npmrc, even if it is added.

What I had in mind was using the `pkgConfig` to override the source attribute so that it fetches the source with the token. Checking at what yarn2nix code does however I now realise that won't be possible.

Here is what I think would be the easiest way (even if it's not exactly ideal).
- use yarn2nix to generate a `yarn.nix`. That is a file that contains all the dependency, how and where to fetch them. In that file you can replace your dependency with the url including the token.
- This is not ideal in that it adds a secret to a file that shouldn't have it. So the counterpart is that you should probably not commit that file to your repo and just keep it on local.

I'm not the one who wrote the original yarn2nix and we are currently trying to make the next version of this tool.
@DavHau we have to potentially consider this use case of dependencies that require secrets (I have no good idea yet on how to handle that, just saying it here so we keep it in mind somewhere).

@loafofpiecrust let me know if any of this doesn't make sense or if you struggle with anything.
