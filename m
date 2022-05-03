From: "ShrykeWindgrace" <ShrykeWindgrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Tue, 03 May 2022 13:56:33 +0000
Message-ID: <170641.rc863807363@nixpkgs.nixlore.dev>
In-Reply-To: <170641.rc863697407@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev> <170641.rc863697407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#discussion_r863807363
X-GitHub-Login: ShrykeWindgrace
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

@balsoft I took tags directly from [release scripts](https://github.com/JanDeDobbeleer/oh-my-posh/blob/v7.72.5/src/.goreleaser.yml); and took a guess that [definition of buildGoModule](https://github.com/NixOS/nixpkgs/blob/7beebb590d541ffa534aa34b0b163f81c3c72c2c/pkgs/development/go-modules/generic/default.nix#L13) would have a corresponding attribute.

And fixup tries to `patchELF` a statically-linked binary,  which does not have much sense, does it? I do not have a strong opinion on this. In the end of the day, the executable still works.
