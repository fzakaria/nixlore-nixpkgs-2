From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpufetch: init at 0.94
Date: Fri, 09 Apr 2021 00:41:18 +0000
Message-ID: <118411.rc610238211@nixpkgs.nixlore.dev>
In-Reply-To: <118411.patch.96fc3c388026@nixpkgs.nixlore.dev>
References: <118411@nixpkgs.nixlore.dev> <118411.patch.96fc3c388026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118411#discussion_r610238211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpufetch/default.nix b/pkgs/tools/misc/cpufetch/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    install -Dm755 cpufetch   $out/usr/bin/cpufetch

```suggestion
    install -Dm755 cpufetch   $out/bin/cpufetch
```

otherwise nixos will not find it by default.
