From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Mon, 01 Nov 2021 01:06:06 +0000
Message-ID: <139075.rc739905509@nixpkgs.nixlore.dev>
In-Reply-To: <139075.rc733615550@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.rc733615550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r739905509
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -498,38 +385,237 @@ in
> [...]
> +          keep-derivations = true
> +        '';
> +        description = "Additional text appended to <filename>nix.conf</filename>.";
> +      };
> +
> +      settings = mkOption {
> +        type = types.submodule {
> +          freeformType = semanticConfType;

> By the way, there are some modules who use the generator attribute provided by type to generate the output file, where the type attribute is specified under the options tree. Maybe the validation could be specified as part of the type or options to go even more "modular". 

Could you elaborate on the validation mechanism, I am not sure I understand correctly but do you mean using `lib.generators` to generate the config which itself and specifying a schema under an option which gets match to its value? The issue when I thought about it is using a schema which is analogous to the mapping all config options in the `options` tree is it has to be total and essentially match upstream, which increases maintenance burden and is what RFC 42 tries to avoid.
