From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Wed, 22 Jul 2020 22:42:41 +0000
Message-ID: <92621.rc459124579@nixpkgs.nixlore.dev>
In-Reply-To: <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r459124579
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,116 @@
> [...]
> +in {
> +  options = {
> +
> +    services.navidrome = {
> +      enable = mkEnableOption "Enable Navidrome music server and streamer";
> +
> +      settings = lib.mkOption {
> +        type = types.attrs;

Seems like `type = with types; attrsOf (oneOf [ int str ]);` would work here as well, providing more rigid structure.
