From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbb: 2019_U9 -> 2021.1.1
Date: Wed, 13 Jan 2021 08:57:11 +0000
Message-ID: <109113.rc556358394@nixpkgs.nixlore.dev>
In-Reply-To: <109113.patch.349fca7a6314@nixpkgs.nixlore.dev>
References: <109113@nixpkgs.nixlore.dev> <109113.patch.349fca7a6314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109113#discussion_r556358394
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -1,35 +1,30 @@
> [...]
> +    owner = "oneapi-src";
> +    repo = "oneTBB";
> +    rev = "v${version}";
> +    sha256 = "sha256-uI6q+1okoJ7x88ay7XTNMhT+0uYDfu+1zf0RcGCyilc=";
>    };
>  
> -  nativeBuildInputs = optional stdenv.isDarwin fixDarwinDylibNames;
> +  nativeBuildInputs = [ cmake ] ++ optional stdenv.isDarwin fixDarwinDylibNames;

I am not sure if `fixDarwinDylibNames` is still required.
