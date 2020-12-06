From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Sun, 06 Dec 2020 07:06:39 +0000
Message-ID: <106036.rc536974343@nixpkgs.nixlore.dev>
In-Reply-To: <106036.patch.4ff9391b45f0@nixpkgs.nixlore.dev>
References: <106036@nixpkgs.nixlore.dev> <106036.patch.4ff9391b45f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106036#discussion_r536974343
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos.yml b/.github/workflows/manual-nixos.yml
> @@ -0,0 +1,25 @@
> [...]
> +      - uses: actions/checkout@v2
> +        with:
> +          # pull_request_target checks out the base branch by default
> +          ref: refs/pull/${{ github.event.pull_request.number }}/merge
> +      - uses: cachix/install-nix-action@v12
> +        with:
> +          # explicitly enable sandbox
> +          extra_nix_config: sandbox = true

```suggestion
          extra_nix_config: |
            restrict-eval = true
            sandbox = true
```
