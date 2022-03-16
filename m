From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: split off helper functions into systemd-lib
Date: Wed, 16 Mar 2022 21:02:17 +0000
Message-ID: <164317.rc828446758@nixpkgs.nixlore.dev>
In-Reply-To: <164317.rc828281196@nixpkgs.nixlore.dev>
References: <164317@nixpkgs.nixlore.dev> <164317.rc828281196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164317#discussion_r828446758
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -235,4 +236,205 @@ in rec {
> [...]
> +      '').overrideAttrs (_: {
> +        # The derivation name is different from the script file name
> +        # to keep the script file name short to avoid cluttering logs.
> +        name = "unit-script-${scriptName}";
> +      });
> +    in "${out}/bin/${scriptName}";
> +
> +  unitConfig = { config, options, ... }: {

The internal options would be ideal. I started out with `systemd = mkOption { type = submoduleWith { modules = [ units ... ]; } }`, but that resulted in problems. Iteratively I came to the solution in the branch. Can you explain how https://github.com/NixOS/nixpkgs/pull/156533 can make the branch better?
