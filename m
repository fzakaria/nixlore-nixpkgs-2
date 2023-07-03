From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kns: init @ 86502949c31432bd95895cfb26d1c5893c533d5c
Date: Mon, 03 Jul 2023 21:23:18 +0000
Message-ID: <193995.rc1251289019@nixpkgs.nixlore.dev>
In-Reply-To: <193995.patch.49eee631f4fb@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev> <193995.patch.49eee631f4fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995#discussion_r1251289019
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -m755 ./bin/kns -D $out/bin/kns

```suggestion
    substituteInPlace bin/kns bin/ktx --replace fzf ${fzf}/bin/fzf --replace kubectl ${kubectl}/bin/kubectl
    install -D -m755 -t $out/bin bin/kns bin/ktx
```
