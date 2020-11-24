From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.binary-search: unbreak and patch
Date: Tue, 24 Nov 2020 08:38:06 +0000
Message-ID: <104426.rc529293211@nixpkgs.nixlore.dev>
In-Reply-To: <104426.patch.810bc3c38e4d@nixpkgs.nixlore.dev>
References: <104426@nixpkgs.nixlore.dev> <104426.patch.810bc3c38e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104426#discussion_r529293211
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -261,7 +261,7 @@ self: super: {
>          });
>    aws-kinesis = dontCheck super.aws-kinesis;            # needs aws credentials for testing
>    binary-protocol = dontCheck super.binary-protocol;    # http://hydra.cryp.to/build/499749/log/raw
> -  binary-search = dontCheck super.binary-search;
> +  binary-search = dontCheck (appendPatch super.binary-search ./patches/binary-search-fix-for-ghc-8.patch);

Normally we try not to carry around patches here in nixpkgs.  Would it be possible to pull this patch from upstream using `fetchpatch`?  There should be examples of using `fetchpatch` in this file.

And of course reporting this problem upstream would help the rest of the Haskell community as well.
