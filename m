From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Fri, 14 Apr 2023 16:44:34 +0000
Message-ID: <225401.rc1167064518@nixpkgs.nixlore.dev>
In-Reply-To: <225401.patch.023afcc3acc3@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.patch.023afcc3acc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1167064518
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/box/default.nix b/pkgs/development/php-packages/box/default.nix
> @@ -1,28 +1,20 @@
> [...]
> -  nativeBuildInputs = [ makeWrapper ];
> -
> -  installPhase = ''
> -    runHook preInstall
> -    mkdir -p $out/bin
> -    install -D $src $out/libexec/box/box.phar
> -    makeWrapper ${php}/bin/php $out/bin/box \
> -      --add-flags "-d phar.readonly=0 $out/libexec/box/box.phar"

IIRC, tnis is needed for box to be useable for creating phar archives.
