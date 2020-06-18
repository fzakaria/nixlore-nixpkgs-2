From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wasabibackend: init 1.1.11.1
Date: Thu, 18 Jun 2020 12:51:07 +0000
Message-ID: <90884.rc442201496@nixpkgs.nixlore.dev>
In-Reply-To: <90884.rc442190803@nixpkgs.nixlore.dev>
References: <90884@nixpkgs.nixlore.dev> <90884.rc442190803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90884#discussion_r442201496
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wasabibackend.nix b/nixos/modules/services/networking/wasabibackend.nix
> @@ -0,0 +1,145 @@
> [...]
> +          description = "RPC user for the bitcoin endpoint.";
> +        };
> +
> +        password = mkOption {
> +          type = types.str;
> +          default = "password";
> +          description = "RPC password for the bitcoin endpoint. Warning: this is stored in cleartext in the Nix store! Use <literal>configFile</literal> if needed.";
> +        };

I solved it by proposing `customConfigFile` as there is many more configuration which are sadly undocumented. And given Wasabi backend is not using SSL for RPC, that password is not very safe in the first place.
