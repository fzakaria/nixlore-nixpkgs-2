From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transcrypt: 1.1.0 -> 2.2.3
Date: Sun, 06 Aug 2023 05:04:12 +0000
Message-ID: <247309.rc1285153302@nixpkgs.nixlore.dev>
In-Reply-To: <247309.rc1285147472@nixpkgs.nixlore.dev>
References: <247309@nixpkgs.nixlore.dev> <247309.rc1285147472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247309#discussion_r1285153302
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/transcrypt/default.nix b/pkgs/applications/version-management/transcrypt/default.nix
> @@ -32,6 +30,16 @@ stdenv.mkDerivation rec {
> [...]
> +  installCheckPhase = ''
> +    if [[ "$($out/bin/transcrypt --version)" == "${pname} ${version}" ]] ; then
> +      echo "${pname} passed install check"
> +    else
> +      echo "${pname} failed install check"
> +      return 1
> +    fi
> +  '';

moved to passthru version testing in https://github.com/NixOS/nixpkgs/pull/247309/commits/3b4cceb8783108734460bb899f8d774d10bb729b

Thanks for the heads up
