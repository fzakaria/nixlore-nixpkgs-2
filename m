From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Mon, 09 May 2022 11:03:47 +0000
Message-ID: <153481.rc867892745@nixpkgs.nixlore.dev>
In-Reply-To: <153481.rc867877574@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.rc867877574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r867892745
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird-lg.nix b/nixos/modules/services/networking/bird-lg.nix
> @@ -0,0 +1,260 @@
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.bird-lg;
> +        defaultText = literalExpression "pkgs.bird-lg";
> +        description = "The Bird Looking Glass package to use.";
> +      };
> +
> +      user = mkOption {

This user should be the one used by bird, defined [here](https://github.com/NixOS/nixpkgs/blob/61ed7d351afd59164b5a224b640ee44d614a7fc0/nixos/modules/services/networking/bird.nix#L93-L100)
