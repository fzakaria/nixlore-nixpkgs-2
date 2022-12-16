From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ta-lib: init at 0.4.0
Date: Fri, 16 Dec 2022 09:19:23 +0000
Message-ID: <206363.rc1050527439@nixpkgs.nixlore.dev>
In-Reply-To: <206363.patch.d1eca0bf6cf0@nixpkgs.nixlore.dev>
References: <206363@nixpkgs.nixlore.dev> <206363.patch.d1eca0bf6cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206363#discussion_r1050527439
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ta-lib/default.nix b/pkgs/development/libraries/ta-lib/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rafa-dot-el";
> +    repo = "talib";
> +    rev = "${version}";
> +    sha256 = "sha256-bIzN8f9ZiOLaVzGAXcZUHUh/v9z1U+zY+MnyjJr1lSw=";
> +  };
> +
> +  nativeBuildInputs = [ gcc pkg-config autoreconfHook autoPatchelfHook ];

Are `gcc` and `autoPatchelfHook` really required?

`gcc` should be part of `stdenv` already.

`autoPatchelfHook` shouldn't be needed when building something from source.
