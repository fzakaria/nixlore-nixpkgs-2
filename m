From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppp: disable IPX on musl
Date: Tue, 31 Jan 2023 21:26:24 +0000
Message-ID: <213757.rc1092497861@nixpkgs.nixlore.dev>
In-Reply-To: <213757.patch.ed5afe8b9d0e@nixpkgs.nixlore.dev>
References: <213757@nixpkgs.nixlore.dev> <213757.patch.ed5afe8b9d0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213757#discussion_r1092497861
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ppp/default.nix b/pkgs/tools/networking/ppp/default.nix
> @@ -53,6 +53,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # This can probably be removed if version > 2.4.9, as IPX support
> +  # has been removed upstream[1].  Just check whether pkgsMusl.ppp
> +  # still builds.
> +  #
> +  # [1]: https://github.com/ppp-project/ppp/commit/c2881a6b71a36d28a89166e82820dc5e711fd775
> +  NIX_CFLAGS_COMPILE =
> +    lib.optionalString stdenv.hostPlatform.isMusl "-UIPX_CHANGE";

I don't have much context here. Just trying to understand.
Where does `-UIPX_CHANGE` come from?
