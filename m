From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig_210: remove package
Date: Tue, 18 Aug 2020 23:23:15 +0000
Message-ID: <93562.rc472546843@nixpkgs.nixlore.dev>
In-Reply-To: <93562.rc472213377@nixpkgs.nixlore.dev>
References: <93562@nixpkgs.nixlore.dev> <93562.rc472213377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93562#discussion_r472546843
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -200,59 +176,49 @@ let
> [...]
> +          $dst/
> +
> +    # update 51-local.conf path to look at local.conf
> +    rm  $dst/51-local.conf
> +
> +    substitute ${pkg.out}/etc/fonts/conf.d/51-local.conf \
> +               $dst/51-local.conf \
> +               --replace local.conf /etc/fonts/${pkg.configVersion}/local.conf

These six lines should have remained removed. I will not get to filing PR before tomorrow.
