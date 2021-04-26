From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cache manual results only for pushes
Date: Mon, 26 Apr 2021 07:43:19 +0000
Message-ID: <120555.rc620047669@nixpkgs.nixlore.dev>
In-Reply-To: <120555.rc619687535@nixpkgs.nixlore.dev>
References: <120555@nixpkgs.nixlore.dev> <120555.rc619687535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120555#discussion_r620047669
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixpkgs.yml b/.github/workflows/manual-nixpkgs.yml
> @@ -13,14 +12,8 @@ jobs:
> [...]
> -        with:
> -          # pull_request_target checks out the base branch by default
> -          ref: refs/pull/${{ github.event.pull_request.number }}/merge
> +      - uses: actions/checkout@v2.3.4
>        - uses: cachix/install-nix-action@v13
> -        with:
> -          # explicitly enable sandbox
> -          extra_nix_config: sandbox = true

It's the default value, so it provides no benefit. It would also break macOS in case we'd enable it.
