From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Sat, 10 Oct 2020 14:29:36 +0000
Message-ID: <92621.rc502796403@nixpkgs.nixlore.dev>
In-Reply-To: <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r502796403
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,101 @@
> [...]
> +in {
> +  options = {
> +
> +    services.navidrome = {
> +      enable = mkEnableOption "Navidrome music server and streamer";
> +
> +      settings = lib.mkOption {
> +        type = with types; attrsOf (oneOf [ int str ]);

It would be good to use the toml format from https://github.com/NixOS/nixpkgs/pull/75584
