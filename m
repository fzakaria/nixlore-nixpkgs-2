From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.binary-search: unbreak and patch
Date: Thu, 14 Jan 2021 19:38:21 +0000
Message-ID: <104426.rc557648239@nixpkgs.nixlore.dev>
In-Reply-To: <104426.rc529293211@nixpkgs.nixlore.dev>
References: <104426@nixpkgs.nixlore.dev> <104426.rc529293211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104426#discussion_r557648239
X-GitHub-Login: peti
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

Any progress?
