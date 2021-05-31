From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.packages.deployer: install shell completions
Date: Mon, 31 May 2021 10:16:06 +0000
Message-ID: <124817.rc642381073@nixpkgs.nixlore.dev>
In-Reply-To: <124817.patch.7fc20593c06a@nixpkgs.nixlore.dev>
References: <124817@nixpkgs.nixlore.dev> <124817.patch.7fc20593c06a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124817#discussion_r642381073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/deployer/default.nix b/pkgs/development/php-packages/deployer/default.nix
> @@ -11,12 +11,17 @@ mkDerivation rec {
> [...]
>      mkdir -p $out/bin
>      install -D $src $out/libexec/deployer/deployer.phar
>      makeWrapper ${php}/bin/php $out/bin/dep --add-flags "$out/libexec/deployer/deployer.phar"
> +
> +    # fish support currently broken: https://github.com/deployphp/deployer/issues/2527
> +    installShellCompletion --cmd dep \
> +      --bash <($out/bin/dep autocomplete --install) \
> +      --zsh <($out/bin/dep autocomplete --install)

Are those commands supposed to be the same?
