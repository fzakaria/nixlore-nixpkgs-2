From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: support mod_http_file_share
Date: Thu, 08 Jun 2023 20:33:09 +0000
Message-ID: <171855.rc1223520992@nixpkgs.nixlore.dev>
In-Reply-To: <171855.rc1070475783@nixpkgs.nixlore.dev>
References: <171855@nixpkgs.nixlore.dev> <171855.rc1070475783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171855#discussion_r1223520992
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -418,15 +427,28 @@ let
> [...]
>    };
>  
> +  httpFileShareOpts = { ... }: {
> +    freeformType = with types;
> +      let atom = oneOf [ int bool str (listOf atom) ]; in
> +      attrsOf (nullOr atom) // {
> +        description = "int, bool, string or list of them";
> +      };

oh no, that change was wrong.
