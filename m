From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 21 Jan 2021 21:47:11 +0000
Message-ID: <109561.rc562218481@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r562218481
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,179 @@
> [...]
> +    settings = lib.mkOption {
> +      type = lib.types.submodule {
> +        freeformType = settingsFormat.type;
> +        options.global = {
> +          server_name = lib.mkOption {
> +            type = lib.types.str;
> +            example = "example.com";
> +            default = config.networking.hostName;

Does it make sense for it to default to `networking.hostName`? By default that seems to be `"nixos"`
