From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Fri, 22 Oct 2021 01:37:44 +0000
Message-ID: <139075.rc734166148@nixpkgs.nixlore.dev>
In-Reply-To: <139075.rc733615550@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.rc733615550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r734166148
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

I think the first approach(your suggestion) is easier to implement and less error prone, but I am not sure if having the error/warning at the derivation level as opposed to the module system level is acceptable.
