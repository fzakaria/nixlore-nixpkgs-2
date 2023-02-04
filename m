From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: init at 3.0.2
Date: Sat, 04 Feb 2023 17:08:25 +0000
Message-ID: <214563.rc1096561732@nixpkgs.nixlore.dev>
In-Reply-To: <214563.patch.4f755346aa67@nixpkgs.nixlore.dev>
References: <214563@nixpkgs.nixlore.dev> <214563.patch.4f755346aa67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214563#discussion_r1096561732
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/flaresolverr/default.nix b/pkgs/servers/flaresolverr/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    --replace "NIX_STORE_DRIVER_PATH" "${pkgs.chromedriver}/bin/chromedriver"
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/share
> +    cp -r src $out/share
> +    cp package.json $out/share
> +  '';

this should contain `runHook preInstall` and `runHook postInstall` if I’m not mistaken
