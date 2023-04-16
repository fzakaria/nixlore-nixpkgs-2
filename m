From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Sun, 16 Apr 2023 10:44:53 +0000
Message-ID: <225401.rc1167817722@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1163262668@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1163262668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1167817722
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/php-cs-fixer/default.nix b/pkgs/development/php-packages/php-cs-fixer/default.nix
> @@ -1,28 +1,21 @@
> [...]
> -    runHook preInstall
> -    mkdir -p $out/bin
> -    install -D $src $out/libexec/php-cs-fixer/php-cs-fixer.phar
> -    makeWrapper ${php}/bin/php $out/bin/php-cs-fixer \
> -      --add-flags "$out/libexec/php-cs-fixer/php-cs-fixer.phar"
> -    runHook postInstall
> +  postInstall = ''
> +     ln -s $out/share/php/${pname}/${pname} $out/bin/${pname}

Done.
