From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Tue, 29 Aug 2023 14:43:44 +0000
Message-ID: <119132.c1697586104@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1697586104
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Now that the blocking change to `mkYarnPackage` is gone, I consider this good to go.

Only question left might be what you think about my change to `pkgs/development/beam-modules/build-mix.nix`. From how I grew to understand the mix build system, as an application developer you can configure your dependencies in an extremely flexible way by putting build-time configuration into `config/`. In Mobilizon's case some dependencies need to able to read that config at build time. I made that possible by setting the new `appConfig` arg to the `config/` dir of Mobilizon src for every Mix dependency.

This is of course bad news for Nix users, as every change to the source code is going to invalidate every single Mix dependency. Therefore I made the `appConfig` option opt-in.

Would you like to have a separate PR for that or would you consider this uncontroversial enough to merge right away? If yes, just give me the sign to squash everything :)
