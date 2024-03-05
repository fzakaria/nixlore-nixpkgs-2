From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 05 Mar 2024 19:55:51 +0000
Message-ID: <234651.c1979525894@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1979525894
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmmm, i see this only supports finalAttrs: and not prevAttrs:
> is there any sane ways to get that working?

The build helper implementation `finalAttrs: args: { ... }` supports `finalAttrs` and `args`.

It's different from `lib.extend`, as `finalAttrs: args: { ... }` *determines* the arguments to be passed to `mkDerivationBase`, and that `args` won't be passed into `mkDerivationBase` without going through `finalAttrs: args: { ... }`
