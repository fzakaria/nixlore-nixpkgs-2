From: "svmhdvn" <svmhdvn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: unbreak packages
Date: Wed, 25 Nov 2020 03:56:11 +0000
Message-ID: <104741.rc530092104@nixpkgs.nixlore.dev>
In-Reply-To: <104741.rc529302491@nixpkgs.nixlore.dev>
References: <104741@nixpkgs.nixlore.dev> <104741.rc529302491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104741#discussion_r530092104
X-GitHub-Login: svmhdvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1502,4 +1502,8 @@ self: super: {
>      excludes = [ "stack.yaml" "sources.json" "src/Cachix/Types/Session.hs" "src/Cachix/API/Signing.hs" "cachix-api.cabal" "workflows/test.yml" ];
>    });
>  
> +  # 2020-11-23: Disable tests due to an incorrect call of `fail` on a Monad
> +  # rather than a MonadFail
> +  blas-hs = dontCheck super.blas-hs;

Done.
