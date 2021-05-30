From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sun, 30 May 2021 07:45:54 +0000
Message-ID: <123896.rc642035960@nixpkgs.nixlore.dev>
In-Reply-To: <123896.rc641968978@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.rc641968978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r642035960
X-GitHub-Login: jojosch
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

Using `pkgs.formats.ini` now.
