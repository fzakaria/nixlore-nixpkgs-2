From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Sun, 06 Dec 2020 06:50:18 +0000
Message-ID: <106036.rc536971932@nixpkgs.nixlore.dev>
In-Reply-To: <106036.patch.4ff9391b45f0@nixpkgs.nixlore.dev>
References: <106036@nixpkgs.nixlore.dev> <106036.patch.4ff9391b45f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106036#discussion_r536971932
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixpkgs.yml b/.github/workflows/manual-nixpkgs.yml
> @@ -0,0 +1,25 @@
> [...]
> +          # explicitly enable sandbox
> +          extra_nix_config: sandbox = true
> +      - uses: cachix/cachix-action@v8
> +        with:
> +          name: nixpkgs-ci
> +          signingKey: '${{ secrets.CACHIX_SIGNING_KEY }}'
> +      - name: Building Nixpkgs manual
> +        run: nix-build pkgs/top-level/release.nix -A manual

```suggestion
        run: nix-build --option restrict-eval true pkgs/top-level/release.nix -A manual
```
