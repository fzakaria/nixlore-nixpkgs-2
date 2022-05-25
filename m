From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Wed, 25 May 2022 22:31:38 +0000
Message-ID: <170641.rc882165100@nixpkgs.nixlore.dev>
In-Reply-To: <170641.rc863697407@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev> <170641.rc863697407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#discussion_r882165100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/oh-my-posh/default.nix b/pkgs/tools/misc/oh-my-posh/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  vendorSha256 = "AzfNq6t+Zk4eI0v6lWTzpcEmHPxF/3Lrk9g/OgOoTmI=";
> +
> +  ldflags = [ "-a" "-s" "-w" "-X" "main.Version=${version}" "-extldflags" ''"-static"'' ];
> +
> +  tags = [ "netgo" "osusergo" "static_build" ];
> +
> +  dontFixup = true;

Please remove it. This also disabled other hooks which is most likely unwanted.
