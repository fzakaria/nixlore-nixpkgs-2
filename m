From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Sun, 06 Dec 2020 07:02:40 +0000
Message-ID: <106036.rc536973807@nixpkgs.nixlore.dev>
In-Reply-To: <106036.rc536971859@nixpkgs.nixlore.dev>
References: <106036@nixpkgs.nixlore.dev> <106036.rc536971859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106036#discussion_r536973807
X-GitHub-Login: zowoq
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

I don't think the `paths` filter works with job matrix?
