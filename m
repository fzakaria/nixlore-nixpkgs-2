From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: 7.1 -> 7.2
Date: Wed, 26 Jul 2023 14:28:51 +0000
Message-ID: <245529.rc1275046037@nixpkgs.nixlore.dev>
In-Reply-To: <245529.rc1275038252@nixpkgs.nixlore.dev>
References: <245529@nixpkgs.nixlore.dev> <245529.rc1275038252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245529#discussion_r1275046037
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -46,7 +46,10 @@ stdenv.mkDerivation rec {
>  
>    hardeningEnable = [ "pie" ];
>  
> -  cmakeFlags = lib.optionals (msaClientID != null) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]
> +  cmakeFlags = [
> +    # downstream branding
> +    "-DLauncher_BUILD_PLATFORM=nixpkgs"
> +  ] ++ lib.optionals (msaClientID != null) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]

thanks, I think this is fine then, thank you very much!
