From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add misskey package and module
Date: Tue, 01 Mar 2022 03:49:06 +0000
Message-ID: <161855.rc816428396@nixpkgs.nixlore.dev>
In-Reply-To: <161855.patch.adcdf5efbf0f@nixpkgs.nixlore.dev>
References: <161855@nixpkgs.nixlore.dev> <161855.patch.adcdf5efbf0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161855#discussion_r816428396
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misskey/default.nix b/pkgs/servers/misskey/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +    yarn build
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/packages/client
> +    ln -s /var/lib/misskey $out/files
> +    ln -s /etc/misskey $out/.config

Misskey config can include secrets like database passwords, so maybe a better idea would be to symlink `/run/misskey`, and then in the pre-start `envsubst` potential passwords into the config file and output it there?
