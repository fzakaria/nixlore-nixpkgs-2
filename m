From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak hevm
Date: Sat, 31 Dec 2022 11:59:42 +0000
Message-ID: <208484.rc1059633890@nixpkgs.nixlore.dev>
In-Reply-To: <208484.patch.b80c4e945d7d@nixpkgs.nixlore.dev>
References: <208484@nixpkgs.nixlore.dev> <208484.patch.b80c4e945d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208484#discussion_r1059633890
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -723,10 +723,7 @@ self: super: builtins.intersectAttrs super {
>      '';
>    }) super.haskell-language-server;
>  
> -  # NOTE: this patch updates the hevm code to work with the latest packages that broke the build
> -  # it's temporary until hevm version 0.50.0 is released - https://github.com/ethereum/hevm/milestone/1
> -  # tests depend on a specific version of solc
> -  hevm = dontCheck (appendPatch ./patches/hevm-update-deps.patch super.hevm);
> +  hevm = dontCheck super.hevm;

Could you leave a comment about why tests are disabled?

Thanks for removing the patch!
