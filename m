From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd-image-server: init at 0.0.4
Date: Wed, 03 Nov 2021 13:09:51 +0000
Message-ID: <144174.rc741919553@nixpkgs.nixlore.dev>
In-Reply-To: <144174.rc741854446@nixpkgs.nixlore.dev>
References: <144174@nixpkgs.nixlore.dev> <144174.rc741854446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144174#discussion_r741919553
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lxd-image-server.nix b/nixos/modules/services/networking/lxd-image-server.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +          ${pkgs.lxd-image-server}/bin/lxd-image-server init
> +        '';
> +
> +        serviceConfig = {
> +          User = "lxd-image-server";
> +          Group = cfg.group;
> +          PermissionsStartOnly = true;

I'd say keeping it cumbersome is bad because it 1) is still extra effort to find and enable it 2) you could say "buildFHSUserEnv" shouldn't exist, but that doesn't make the edge cases go away where sometimes that's the better option. here it might not be the best tho.

tmpfiles "d" directive wants to cleanup the directory aswell... not sure if that's what i want
