From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd-image-server: init at 0.0.4
Date: Wed, 03 Nov 2021 12:53:29 +0000
Message-ID: <144174.rc741906265@nixpkgs.nixlore.dev>
In-Reply-To: <144174.rc741854446@nixpkgs.nixlore.dev>
References: <144174@nixpkgs.nixlore.dev> <144174.rc741854446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144174#discussion_r741906265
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

I've seen that it's just cumbersome, it'd rather just do regular preStart and then have some magic in between add the +

Perhaps that should be added.
