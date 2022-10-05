From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune-mod: create fortuneExtensions
Date: Wed, 05 Oct 2022 20:39:48 +0000
Message-ID: <194516.rc988334053@nixpkgs.nixlore.dev>
In-Reply-To: <194516.patch.2cee8a2a324d@nixpkgs.nixlore.dev>
References: <194516@nixpkgs.nixlore.dev> <194516.patch.2cee8a2a324d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194516#discussion_r988334053
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fortune/extensions/blag-fortune.nix b/pkgs/tools/misc/fortune/extensions/blag-fortune.nix
> @@ -0,0 +1,34 @@
> [...]
> +  # NOTE: this is needed for strfile in installPhase
> +  buildInputs = [ fortune ];
> +
> +  installPhase = ''
> +  cat people/* anarchism
> +  strfile anarchism
> +  install -D -t $out/share/fortunes anarchism
> +  install -D -t $out/share/fortunes anarchism.dat

```suggestion
    install -Dm644 -t $out/share/fortunes anarchism
    install -Dm644 -t $out/share/fortunes anarchism.dat
```
