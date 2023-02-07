From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lens: add aarch64-darwin support
Date: Tue, 07 Feb 2023 17:53:30 +0000
Message-ID: <205348.rc1099011715@nixpkgs.nixlore.dev>
In-Reply-To: <205348@nixpkgs.nixlore.dev>
References: <205348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205348#discussion_r1099011715
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30134,7 +30134,11 @@ with pkgs;
> [...]
>    legitify = callPackage ../development/tools/legitify { };
>  
> -  lens = callPackage ../applications/networking/cluster/lens { };
> +  lens =
> +    if stdenv.isDarwin then
> +      callPackage ../applications/networking/cluster/lens/darwin.nix { }
> +    else
> +      callPackage ../applications/networking/cluster/lens { };

I would prefer moving this logic to `default.nix`, while renaming the original `default.nix` to `linux.nix`.
