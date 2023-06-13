From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway-unwrapped: rename wlroots_0_16 argument to wlroots
Date: Tue, 13 Jun 2023 14:13:43 +0000
Message-ID: <237044.rc1228201802@nixpkgs.nixlore.dev>
In-Reply-To: <237044.rc1227319801@nixpkgs.nixlore.dev>
References: <237044@nixpkgs.nixlore.dev> <237044.rc1227319801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237044#discussion_r1228201802
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -16,7 +16,7 @@ assert extraSessionCommands != "" -> withBaseWrapper;
>  with lib;
>  
>  let
> -  sway = sway-unwrapped.override { inherit isNixOS enableXWayland; };
> +  sway = sway-unwrapped.overrideAttrs (oa: { inherit isNixOS enableXWayland; });

I dont know if one is preferred. I've kept the variables in `override` not to break existing setups, also it makes the configuration knobs easier to spot. I find the use of overrideAttrs much easier to work with though because you can explore them via the repl, dump them etc. In the scenario of home-manager, I want to replace the default "sway" package with "swayfx". If I keep the `override`, then home-manager will try to override the settings of swayfx which doesn't accept the same inputs as sway-unwrapped and thus it is not possible. `overrideAttrs` ends up modifying the final derivation and works in both cases so I would say it's better from my point of view ^^ . Let me know if you are still ok to merge, dont want to go against the maintainers
