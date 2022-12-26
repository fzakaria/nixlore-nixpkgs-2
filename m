From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: init at 0.10.0
Date: Mon, 26 Dec 2022 21:02:30 +0000
Message-ID: <207781.rc1057344192@nixpkgs.nixlore.dev>
In-Reply-To: <207781.patch.28354ec5d1d9@nixpkgs.nixlore.dev>
References: <207781@nixpkgs.nixlore.dev> <207781.patch.28354ec5d1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207781#discussion_r1057344192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/allmark/default.nix b/pkgs/servers/allmark/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-JfNn/e+cSq1pkeXs7A2dMsyhwOnh7x2bwm6dv6NOjLU=";
> +  };
> +
> +  goPackagePath = "github.com/andreaskoch/allmark";
> +
> +  postInstall = "mv $out/bin/{cli,${pname}}";

```suggestion
  postInstall = ''
    mv $out/bin/{cli,allmark}
  '';
```
