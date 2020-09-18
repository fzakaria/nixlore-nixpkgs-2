From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackage.binary-search: unbreak
Date: Fri, 18 Sep 2020 06:39:23 +0000
Message-ID: <98196.rc490733189@nixpkgs.nixlore.dev>
In-Reply-To: <98196@nixpkgs.nixlore.dev>
References: <98196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98196#discussion_r490733189
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -235,7 +235,7 @@ self: super: {
>    aws = dontCheck super.aws;                            # needs aws credentials
>    aws-kinesis = dontCheck super.aws-kinesis;            # needs aws credentials for testing
>    binary-protocol = dontCheck super.binary-protocol;    # http://hydra.cryp.to/build/499749/log/raw
> -  binary-search = dontCheck super.binary-search;
> +  binary-search = dontCheck (appendPatch super.binary-search ./patches/binary-search-1.0.0.3-ghc-8.8.patch);

Is there anyway you can pull this patch from upstream?  Normally we try to avoid carrying around patches here in nipxkgs if possible.

Check in this file for uses of `fetchpatch` to see how this can be done.
