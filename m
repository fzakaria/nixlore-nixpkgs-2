From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Sun, 31 Oct 2021 06:49:12 +0000
Message-ID: <139075.rc739765668@nixpkgs.nixlore.dev>
In-Reply-To: <139075.rc733615550@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.rc733615550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r739765668
X-GitHub-Login: ShamrockLee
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

> but I am not sure if having the error/warning at the derivation level as opposed to the module system level is acceptable.

I'm still a novice here. IMHO, the modular configurations eventually comes down to the derivation that generates the `nix.conf` file. As the generation process itself is already outside (or underneath) the modular expressions, the vlidation of the output file `nix.conf` would not create an extra  "non-modulalized" part.

By the way, there are some modules who use the `generator` attribute provided by `type` to generate the output file, where the `type` attribute is specified under the `options` tree. Maybe the validation could be specified as part of the `type` or `options` to go even more "modular". This would probably go through some "consesus-reaching" process such as an additional issue or an RFC, and modules using a rather imperative way of validation would then be modified to fit into the standardized pattern.
