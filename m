From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cardano-wallet
Date: Fri, 25 Feb 2022 20:41:11 +0000
Message-ID: <161723.rc815141657@nixpkgs.nixlore.dev>
In-Reply-To: <161723.patch.a71f6dbbf2d5@nixpkgs.nixlore.dev>
References: <161723@nixpkgs.nixlore.dev> <161723.patch.a71f6dbbf2d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161723#discussion_r815141657
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -363,6 +365,39 @@ self: super: {
> [...]
> +
> +  ekg-core = doJailbreak super.ekg-core;
> +  ekg-json = doJailbreak super.ekg-json;
> +
> +  io-streams-haproxy = doJailbreak super.io-streams-haproxy;
> +
> +  OneTuple = addBuildDepend self.hashable super.OneTuple;
> +  universe-base = addBuildDepend self.OneTuple super.universe-base;

This fix should only be added for the appropriate compilers, see 1aa02b5.
