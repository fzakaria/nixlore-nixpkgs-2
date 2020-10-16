From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModules: switch runVend flag don't rebuild vendor derivation
Date: Fri, 16 Oct 2020 09:11:31 +0000
Message-ID: <100680.c709927341@nixpkgs.nixlore.dev>
In-Reply-To: <100680@nixpkgs.nixlore.dev>
References: <100680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100680#issuecomment-709927341
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the caveat of fixed output derivations - they don't attempt rebuilding them if it's already in the cache. The real `src` that `buildGoModule` needs to build, gets the modified value of `runVend` but it doesn't care about it since if the hash is the same, nix concludes there shouldn't be a need to rebuild it.
