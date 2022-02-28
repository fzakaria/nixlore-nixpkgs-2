From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 28 Feb 2022 20:05:16 +0000
Message-ID: <158605.rc816212574@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815500663@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815500663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r816212574
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-synapse.nix b/nixos/modules/services/matrix/matrix-synapse.nix
> @@ -0,0 +1,768 @@
> [...]
> +  options = {
> +    services.matrix-synapse = {
> +      enable = mkEnableOption "matrix.org synapse";
> +
> +      configFile = mkOption {
> +        type = types.str;
> +        default = configFile;
> +        readOnly = true;

Is that why you originally set it from within `config` instead of here?

https://github.com/NixOS/nixpkgs/blob/4bbac52419458651fb0e00f44317236af4d81c1b/nixos/modules/services/misc/matrix-synapse.nix#L771
