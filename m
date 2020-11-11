From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell: Add hoogle option to developPackage
Date: Wed, 11 Nov 2020 03:02:38 +0000
Message-ID: <103061.rc521063094@nixpkgs.nixlore.dev>
In-Reply-To: <103061.rc520616425@nixpkgs.nixlore.dev>
References: <103061@nixpkgs.nixlore.dev> <103061.rc520616425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103061#discussion_r521063094
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -77,6 +77,12 @@ rec {
> [...]
>        in fApplied // g self super';
>  
> +  # Compose several extending functions of the type expected by 'extends' into
> +  # one where changes made in preceding functions are made available to
> +  # subsequent ones.
> +  composeExtensionss =
> +    lib.foldr (x: y: composeExtensions x y) (self: super: {});
> +

Done done done
