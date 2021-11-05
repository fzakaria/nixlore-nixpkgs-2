From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeflate: register static build as test (ref: #144207)
Date: Fri, 05 Nov 2021 13:19:38 +0000
Message-ID: <144438.rc743653812@nixpkgs.nixlore.dev>
In-Reply-To: <144438.rc743641748@nixpkgs.nixlore.dev>
References: <144438@nixpkgs.nixlore.dev> <144438.rc743641748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144438#discussion_r743653812
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeflate/default.nix b/pkgs/development/libraries/libdeflate/default.nix
> @@ -23,11 +36,12 @@ stdenv.mkDerivation rec {
> [...]
>      license = licenses.mit;
>      homepage = "https://github.com/ebiggers/libdeflate";
>      platforms = platforms.unix;
> -    maintainers = with maintainers; [ orivej ];
> +    maintainers = with maintainers; [ orivej kaction ];
>    };
> -}
> +} // (if stdenv.hostPlatform.isStatic then staticArgs else { }))

Done.
