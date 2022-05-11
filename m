From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Wed, 11 May 2022 09:45:10 +0000
Message-ID: <153481.rc870095412@nixpkgs.nixlore.dev>
In-Reply-To: <153481.rc867877574@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.rc867877574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r870095412
X-GitHub-Login: aanderse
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

But you don't know that this service is enabled. If this service has a hard requirement on another service an assertion should be added to this module.
