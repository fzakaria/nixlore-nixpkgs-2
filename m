From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: cleanup and improve metrics
Date: Tue, 08 Aug 2023 09:35:50 +0000
Message-ID: <247527.rc1286867235@nixpkgs.nixlore.dev>
In-Reply-To: <247527.rc1285764074@nixpkgs.nixlore.dev>
References: <247527@nixpkgs.nixlore.dev> <247527.rc1285764074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247527#discussion_r1286867235
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -7,41 +7,34 @@
> [...]
> +, extraPostFetch ? ""
>  
> +# Optionally move the contents of the unpacked tree up one level.
> +#, stripRoot ? true
> +# Allows to set the extension for the intermediate downloaded
> +# file. This can be used as a hint for the unpackCmdHooks to select
> +# an appropriate unpacking tool.
> +#, extension ? null

... But it will get caught in the `fetchurl` derivation.
