From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Tue, 02 Nov 2021 09:24:40 +0000
Message-ID: <139075.rc740860612@nixpkgs.nixlore.dev>
In-Reply-To: <139075.rc733615550@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.rc733615550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r740860612
X-GitHub-Login: roberth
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

@polykernel 

> not sure if having the error/warning at the derivation level as opposed to the module system level is acceptable.

While earlier is better, it is still early enough, as derivation builds are also free of side effects.

@ShamrockLee You're thinking of `pkgs.formats`. Not being in `lib`, those can produce a derivation. It's also a better name :)

> Maybe the validation could be specified as part of the type or options to go even more "modular". This would probably go through some "consesus-reaching" process such as an additional issue or an RFC, and modules using a rather imperative way of validation would then be modified to fit into the standardized pattern.

The separation we have right now, with formats producing a `type` that returns plain Nix values instead of a derivation, is quite useful because it allows modules to use values from the config. This wouldn't be possible if the type converted the settings to a derivation directly.
I suppose we could use the formats as 'circular programs' though, taking more advantage of laziness. See #144216
