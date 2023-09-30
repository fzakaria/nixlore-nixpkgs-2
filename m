From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option does not support flakes
Date: Sat, 30 Sep 2023 14:52:06 +0000
Message-ID: <97855.c1741782872@nixpkgs.nixlore.dev>
In-Reply-To: <97855@nixpkgs.nixlore.dev>
References: <97855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97855#issuecomment-1741782872
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is the overlay I've used to make nixos-option work for flakes:
> 
> ```nix
> self: super: {
>   nixos-option = let
>     flake-compact = super.fetchFromGitHub {
>       owner = "edolstra";
>       repo = "flake-compat";
>       rev = "12c64ca55c1014cdc1b16ed5a804aa8576601ff2";
>       sha256 = "sha256-hY8g6H2KFL8ownSiFeMOjwPC8P0ueXpCVEbxgda3pko=";
>     };
>     prefix = ''(import ${flake-compact} { src = /etc/nixos; }).defaultNix.nixosConfigurations.\$(hostname)'';
>   in super.runCommandNoCC "nixos-option" { buildInputs = [ super.makeWrapper ]; } ''
>     makeWrapper ${super.nixos-option}/bin/nixos-option $out/bin/nixos-option \
>       --add-flags --config_expr \
>       --add-flags "\"${prefix}.config\"" \
>       --add-flags --options_expr \
>       --add-flags "\"${prefix}.options\""
>   '';
> }
> ```

Created a PR that adds this workaround optionally for those that want it: https://github.com/NixOS/nixpkgs/pull/258212
