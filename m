From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Fri, 15 Jan 2021 01:11:57 +0000
Message-ID: <108947.rc557800653@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc557679666@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc557679666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r557800653
X-GitHub-Login: kevingriffin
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

Updated to `setEnvironment`. Thanks for the testing!
