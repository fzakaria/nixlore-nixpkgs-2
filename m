From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Thu, 15 Apr 2021 05:56:05 +0000
Message-ID: <116826.rc613775881@nixpkgs.nixlore.dev>
In-Reply-To: <116826.rc613432294@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.rc613432294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r613775881
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsidplayfp/default.nix b/pkgs/development/libraries/libsidplayfp/default.nix
> @@ -1,45 +1,88 @@
> [...]
>  
>    outputs = [ "out" ]
> -    ++ optionals docSupport [ "doc" ];
> +    ++ lib.optionals docSupport [ "doc" ];
> +
> +  configureFlags = [
> +    (lib.optionalString doCheck "--enable-tests")
> +    "--enable-hardsid"

Moved it into a `++ lib.optional` after the fixed list of flags, looks better IMO.
