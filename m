From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Sun, 27 Feb 2022 22:27:31 +0000
Message-ID: <158605.rc815500663@nixpkgs.nixlore.dev>
In-Reply-To: <158605.patch.f799a02bca5a@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.patch.f799a02bca5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r815500663
X-GitHub-Login: Ma27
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

This one should either be `internal` or have a `defaultText`. AFAICS this would currently cause a rebuild of the manual whenever someone changes the synapse config.
