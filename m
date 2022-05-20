From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Fri, 20 May 2022 16:33:32 +0000
Message-ID: <119049.rc878336666@nixpkgs.nixlore.dev>
In-Reply-To: <119049.rc816085911@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.rc816085911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r878336666
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -147,4 +156,202 @@ rec {
> [...]
> +            str
> +            (attrsOf valueType)
> +            (listOf valueType)
> +          ]) // {
> +          description = "Elixir value";
> +        };
> +      in
> +      attrsOf (attrsOf (valueType));

Ah cool, yeah for me as an outsider these colons look absolutely random :D
I think the best implementation would throw an eval error, notifying people about the alternative syntax, but I don't see an easy solution to implement that currently.
This already helps in my specific use case, thanks!
