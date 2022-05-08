From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add "check cherry-picks" github action
Date: Sun, 08 May 2022 22:53:12 +0000
Message-ID: <172098.rc867551785@nixpkgs.nixlore.dev>
In-Reply-To: <172098.rc867551352@nixpkgs.nixlore.dev>
References: <172098@nixpkgs.nixlore.dev> <172098.rc867551352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172098#discussion_r867551785
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cherry-pick.yml b/.github/workflows/check-cherry-pick.yml
> @@ -0,0 +1,76 @@
> [...]
> +    if: github.repository_owner == 'NixOS'
> +    steps:
> +    - uses: actions/checkout@v3
> +      with:
> +        fetch-depth: 0
> +    - name: Check cherry-picks
> +      run: |
> +        # Find alleged cherry-picks

I would agree except it emits github action-specific output (folded sections, warning & error lines)
