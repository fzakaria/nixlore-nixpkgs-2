From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Wed, 22 Jul 2020 20:00:24 +0000
Message-ID: <93629.rc459048662@nixpkgs.nixlore.dev>
In-Reply-To: <93629.patch.be6463cd9d7b@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev> <93629.patch.be6463cd9d7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#discussion_r459048662
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/croc.nix b/nixos/modules/services/networking/croc.nix
> @@ -0,0 +1,78 @@
> [...]
> +  options.services.croc = {
> +    enable = lib.mkEnableOption "croc relay";
> +    ports = lib.mkOption {
> +      type = types.listOf types.port;
> +      default = [9009 9010 9011 9012 9013];
> +      description = "Ports of the relay.";
> +    };
> +    pass = lib.mkOption {

Please remove and include `passwordFile` option instead.
