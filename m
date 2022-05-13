From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auth0-cli: init at 0.11.7
Date: Fri, 13 May 2022 15:24:11 +0000
Message-ID: <171352.rc872516755@nixpkgs.nixlore.dev>
In-Reply-To: <171352.patch.903a09051e7c@nixpkgs.nixlore.dev>
References: <171352@nixpkgs.nixlore.dev> <171352.patch.903a09051e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171352#discussion_r872516755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auth0-cli/default.nix b/pkgs/applications/misc/auth0-cli/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  vendorSha256 = "0r20snd45cq4lwzq8kxqmnbd6s0aqfd4sblijfrpc2a2189shp8s";
> +
> +  preBuild = ''
> +      substituteInPlace ./Makefile \
> +        --replace "\$(shell git describe --abbrev=0)" "v${version}" \
> +        --replace "\$(shell git rev-parse --short HEAD)" "v${version}" \
> +        --replace "\$(shell git rev-parse --verify --abbrev-ref HEAD)" "v${version}" \
> +        --replace "\$(shell git status --porcelain --untracked-files=no)" ""

```suggestion
    substituteInPlace Makefile \
      --replace "\$(shell git describe --abbrev=0)" "v${version}" \
      --replace "\$(shell git rev-parse --short HEAD)" "v${version}" \
      --replace "\$(shell git rev-parse --verify --abbrev-ref HEAD)" "v${version}" \
      --replace "\$(shell git status --porcelain --untracked-files=no)" ""
```
