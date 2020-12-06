From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Sun, 06 Dec 2020 06:49:41 +0000
Message-ID: <106036.rc536971859@nixpkgs.nixlore.dev>
In-Reply-To: <106036.patch.4ff9391b45f0@nixpkgs.nixlore.dev>
References: <106036@nixpkgs.nixlore.dev> <106036.patch.4ff9391b45f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106036#discussion_r536971859
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos.yml b/.github/workflows/manual-nixos.yml
> @@ -0,0 +1,25 @@
> [...]
> +          # explicitly enable sandbox
> +          extra_nix_config: sandbox = true
> +      - uses: cachix/cachix-action@v8
> +        with:
> +          name: nixpkgs-ci
> +          signingKey: '${{ secrets.CACHIX_SIGNING_KEY }}'
> +      - name: Building NixOS manual
> +        run: nix-build nixos/release.nix -A manual.x86_64-linux

```suggestion
        run: nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux
```
