From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Thu, 14 Jan 2021 20:29:50 +0000
Message-ID: <108947.rc557679666@nixpkgs.nixlore.dev>
In-Reply-To: <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r557679666
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -105,72 +135,152 @@ in
> [...]
> -        # allowing configuration changes in, e.g, aliases, to propagate)
> -        set -g __fish_nixos_interactive_config_sourced 1
> -      end
> -    '';
> +    environment = mkMerge [
> +      (mkIf cfg.useBabelfish
> +      {
> +        etc."fish/set-environment.fish".source = babelfishTranslate config.system.build.setEnvironment "setEnvironment";

Nit: either the file should be `setEnvironment.fish`, or the arg to `babelfishTranslate` should be `set-environment`. (This will also need to be changed down below in the `nixos-env-preinit.fish` if you decide to rename the file and not the arg.)

Aside from that, next step is testing all this! If I don't get to it today (I'll try my hardest, I promise), it'll probably be Saturday or Sunday.
