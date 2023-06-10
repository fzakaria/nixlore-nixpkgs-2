From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/system: Support pre-activated images
Date: Sat, 10 Jun 2023 14:07:09 +0000
Message-ID: <237040.rc1225384166@nixpkgs.nixlore.dev>
In-Reply-To: <237040.patch.772d6076e825@nixpkgs.nixlore.dev>
References: <237040@nixpkgs.nixlore.dev> <237040.patch.772d6076e825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237040#discussion_r1225384166
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activatable-system.nix b/nixos/modules/system/activation/activatable-system.nix
> @@ -0,0 +1,48 @@
> [...]
> +      substituteInPlace $out/dry-activate --subst-var out
> +      chmod u+x $out/activate $out/dry-activate
> +      unset activationScript dryActivationScript
> +
> +      mkdir $out/bin
> +      substituteAll ${./switch-to-configuration.pl} $out/bin/switch-to-configuration
> +      chmod +x $out/bin/switch-to-configuration
> +      ${optionalString (pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform) ''

Don't you only need to have `perl` available on the `hostPlatform` ?
