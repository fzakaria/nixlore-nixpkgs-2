From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Sat, 21 Nov 2020 12:58:09 +0000
Message-ID: <93629.rc528193648@nixpkgs.nixlore.dev>
In-Reply-To: <93629.rc459048662@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev> <93629.rc459048662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#discussion_r528193648
X-GitHub-Login: wamserma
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

password file is now supported by upstream, so this option can be changed to disallow a password in the config
