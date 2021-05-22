From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sat, 22 May 2021 03:11:51 +0000
Message-ID: <123896.rc637345449@nixpkgs.nixlore.dev>
In-Reply-To: <123896.r666146475@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.r666146475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r637345449
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mjolnir.nix b/nixos/modules/services/misc/mjolnir.nix
> @@ -0,0 +1,438 @@
> [...]
> +      default = "https://matrix.org";
> +      description = ''
> +        Where the homeserver is located (client-server URL).
> +        This should point at pantalaimon if you're using that.
> +      '';
> +    };
> +
> +    accessToken = mkOption {

We don't need this option. If someone is really motivated to store secrets in the nix store they are free to set the value of `accessTokenFile` to something like `pkgs.writeTextFile "badidea.txt" "notsosecret"`.
