From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway-unwrapped: rename wlroots_0_16 argument to wlroots
Date: Mon, 12 Jun 2023 22:54:11 +0000
Message-ID: <237044.rc1227319801@nixpkgs.nixlore.dev>
In-Reply-To: <237044.patch.898559e730be@nixpkgs.nixlore.dev>
References: <237044@nixpkgs.nixlore.dev> <237044.patch.898559e730be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237044#discussion_r1227319801
X-GitHub-Login: primeos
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

Hm, I would've kept the old code here. IMO `override` is preferable but I've never looked into the technical details and the documentation doesn't make any such statement either so `overrideAttrs` is also fine with me. Enabling both `override` and `overrideAttrs` makes things a bit "confusing" though (but dropping the package arguments probably causes unnecessary trouble for users who `override` Sway.
