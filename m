From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Sun, 24 Oct 2021 22:15:26 +0000
Message-ID: <142758.rc735178169@nixpkgs.nixlore.dev>
In-Reply-To: <142758.patch.4d69ad4b1f41@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.patch.4d69ad4b1f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735178169
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -0,0 +1,185 @@
> [...]
> +        registrationUrl = mkOption {
> +            type = types.str;
> +            description = ''
> +              The URL where the application service is listening for HS requests, from the Matrix HS perspective.#
> +              The default value assumes the bridge runs on the same host as the home server, in the same network.
> +            '';
> +            example = "https://matrix.example.org";
> +            default = "http://${cfg.address}:${toString cfg.port}";

should be a `defaultText` to capture that it depends on other parts of the config
