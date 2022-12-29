From: "andys8" <andys8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages: multistate-0.8.0.4 broken
Date: Thu, 29 Dec 2022 20:03:22 +0000
Message-ID: <207971.c1367560029@nixpkgs.nixlore.dev>
In-Reply-To: <207971@nixpkgs.nixlore.dev>
References: <207971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207971#issuecomment-1367560029
X-GitHub-Login: andys8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Literally, my entire window manager (Xmonad) depends on this one package.

@harryprayiv Could you tell me how you could see that `xmonad` depends on `multistate`? I tried looking into cabals build plan and it doesn't look like there would be a direct or indirect dependency. Not sure though.

On the other hand `brittany` depends on `multistate`.

https://github.com/lspitzner/brittany/blob/e03ab8425bbc5a3171808cee3285480f64d21536/brittany.cabal#L59

It is mentioned in the logs you posted

> error: 1 dependencies of derivation '/nix/store/ly5k1hld2grsrqr7gv7gqblzvjgccl1c-brittany-0.14.0.2.drv' failed to build

And to make it worse: I don't think brittany will ever be updated to GHC 9.2. The project is [unmaintained](https://github.com/lspitzner/brittany/pull/377) and the [effort to update](https://github.com/lspitzner/brittany/pull/366#issuecomment-1295784665) is considered a large change.
