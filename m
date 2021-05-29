From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sat, 29 May 2021 18:17:35 +0000
Message-ID: <123896.rc641968978@nixpkgs.nixlore.dev>
In-Reply-To: <123896.r671764850@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.r671764850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r641968978
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pantalaimon.nix b/nixos/modules/services/misc/pantalaimon.nix
> @@ -0,0 +1,69 @@
> [...]
> +    ListenPort = ${toString instanceConfig.listenPort}
> +    SSL = ${boolToString instanceConfig.ssl}
> +    IgnoreVerification = ${boolToString instanceConfig.ignoreVerification}
> +    UseKeyring = ${if instanceConfig.useKeyring then "Yes" else "No"}
> +    ${optionalString (instanceConfig.proxy != null) ''Proxy = ${instanceConfig.proxy}''}
> +
> +    ${instanceConfig.extraConfig}
> +  '';

Maybe this can use `pkgs.formats.ini` (or a modification thereof)?
