From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Mon, 06 Jun 2022 13:40:20 +0000
Message-ID: <170641.rc890158868@nixpkgs.nixlore.dev>
In-Reply-To: <170641.patch.a7212f5f8555@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev> <170641.patch.a7212f5f8555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#discussion_r890158868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/oh-my-posh/default.nix b/pkgs/tools/misc/oh-my-posh/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  ldflags = [ "-a" "-s" "-w" "-X" "main.Version=${version}" "-extldflags" ''"-static"'' ];
> +
> +  tags = [ "netgo" "osusergo" "static_build" ];
> +
> +  postInstall = ''
> +    mkdir -p $out
> +    cp -r ${src}/themes $out

```suggestion
    mkdir -p $out/share/oh-my-posh
    cp -r ${src}/themes $out/share/oh-my-posh/
```
