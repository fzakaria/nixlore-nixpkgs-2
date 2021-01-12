From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Tue, 12 Jan 2021 22:31:49 +0000
Message-ID: <108739.rc556139810@nixpkgs.nixlore.dev>
In-Reply-To: <108739.rc556060316@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.rc556060316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r556139810
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -88,51 +71,101 @@ in {
> [...]
> -    extraOptions = mkOption {
> -      type = types.listOf types.str;
> -      default = [];
> -      example = [ "-v" "-m randr" ];
> +    settings = mkOption {
> +      type = types.submodule {
> +        freeformType = settingsFormat.type;
> +      };

Well, this actually works TIL. Even tested for a duplicated key in `[general]` and `[redshift]` with different values in `gammastep`, and this worked as expected (it ignored the `[redshift]` and used the values from `[general]`).

Ok, I think it is fair, going to do like you said here.
