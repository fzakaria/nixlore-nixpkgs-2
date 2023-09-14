From: "avrahamappel" <avrahamappel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: slight refactor
Date: Thu, 14 Sep 2023 14:36:24 +0000
Message-ID: <254817.rc1326053650@nixpkgs.nixlore.dev>
In-Reply-To: <254817.rc1326030493@nixpkgs.nixlore.dev>
References: <254817@nixpkgs.nixlore.dev> <254817.rc1326030493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254817#discussion_r1326053650
X-GitHub-Login: avrahamappel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
> @@ -63,7 +67,8 @@ stdenvNoCC.mkDerivation {
>      mkdir -p $out/share/php/phpactor $out/bin
>      cp -r . $out/share/php/phpactor
>      cp -r ${vendor}/vendor $out/share/php/phpactor
> -    ln -s $out/share/php/phpactor/bin/phpactor $out/bin/phpactor
> +    makeBinaryWrapper ${php}/bin/php "$out/bin/phpactor" \

I'm still a beginner at this, so please excuse my ignorance.

I see that `makeWrapper` is an alias for `makeBinaryWrapper`, but isn't it a bit confusing to use the alias which is named the same as a different function?

From 62245943aa12a it seems that the shell function was renamed to `makeBinaryWrapper`, and `makeWrapper` was kept as an alias for backwards compatibility
