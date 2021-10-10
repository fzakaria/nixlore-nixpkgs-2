From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dialogbox: init at 1.0+unstable=2020-11-16
Date: Sun, 10 Oct 2021 16:33:04 +0000
Message-ID: <141153.rc725664727@nixpkgs.nixlore.dev>
In-Reply-To: <141153.patch.96c5dc784e6c@nixpkgs.nixlore.dev>
References: <141153@nixpkgs.nixlore.dev> <141153.patch.96c5dc784e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141153#discussion_r725664727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dialogbox/default.nix b/pkgs/tools/misc/dialogbox/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -d $out/{bin,share/doc/${pname}}
> +    install dist/dialogbox $out/bin
> +    cp -r demos $out/share/doc/${pname}/demos

```suggestion
    install -d $out/{bin,share/doc/dialogbox}
    install dist/dialogbox $out/bin
    cp -r demos $out/share/doc/dialogbox/demos
```
replacing every occurrence of $pname with pname is a bad idea.
