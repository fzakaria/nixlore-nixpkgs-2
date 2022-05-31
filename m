From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: inherit {cross,local}System
Date: Tue, 31 May 2022 13:37:04 +0000
Message-ID: <175484.c1142147341@nixpkgs.nixlore.dev>
In-Reply-To: <175484@nixpkgs.nixlore.dev>
References: <175484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175484#issuecomment-1142147341
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what happened on aarch64-darwin, let's retry.
> 
> @ofborg build stdenvBootstrapTools

The `unpack` and `test` attributes for the Darwin bootstrap tools seem to be out of date. For `x86_64-darwin`, there's some unnecessary but mostly harmless extra handling of rpaths in `unpack`, but for `aarch64-darwin`, it needs to be more careful to not break the signatures when rewriting the install names of the shipped .dylibs. It's easy enough to fix, but the `test` attribute also needs some attention before it will pass and I've ran out of time for now.

I don't think you need to worry about `aarch64-darwin` for this PR.
