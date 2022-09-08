From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:55:22 +0000
Message-ID: <190129.rc965935355@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965504310@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965504310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965935355
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,280 @@
> [...]
> +    src = with pkgs; runCommand "install-dotnet" ({
> +      outputHashAlgo = "sha256";
> +      outputHash = "sha256-IPQq9MyYrKhJaF85+EBVgT9+N9K1cnhBYPiEcxBbGDk=";
> +      outputHashMode = "recursive";
> +      nativeBuildInputs = [ curl cacert ];
> +    }) ''
> +    bash <(curl -sSL https://dot.net/v1/dotnet-install.sh) \
> +      --version 6.0.107 --install-dir $out

I see, but if we'll need to download a prebuild SDK to bootstrap it regardless, I don't really see much benefit to the 2-stage approach, what can it provide compared to the current approach (to compensate compiling the SDK twice)?
