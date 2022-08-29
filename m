From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lighthouse: init at 2.5.1
Date: Mon, 29 Aug 2022 17:00:53 +0000
Message-ID: <185503.rc957581158@nixpkgs.nixlore.dev>
In-Reply-To: <185503.patch.04c34e130b69@nixpkgs.nixlore.dev>
References: <185503@nixpkgs.nixlore.dev> <185503.patch.04c34e130b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185503#discussion_r957581158
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ];
> +
> +  # https://discourse.nixos.org/t/big-sur-frameworks-issue/10810
> +  # https://github.com/nix-community/nixpkgs-fmt/issues/7
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +

Should the following also be set?:
```
buildFeatures = [ "modern" "gnosis" ];
```
