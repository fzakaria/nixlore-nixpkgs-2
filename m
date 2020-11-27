From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GH Action: merge staging(-next) periodically
Date: Fri, 27 Nov 2020 23:15:37 +0000
Message-ID: <105153.rc531805354@nixpkgs.nixlore.dev>
In-Reply-To: <105153.patch.318f9290475f@nixpkgs.nixlore.dev>
References: <105153@nixpkgs.nixlore.dev> <105153.patch.318f9290475f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105153#discussion_r531805354
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-staging.yml b/.github/workflows/merge-staging.yml
> @@ -0,0 +1,30 @@
> [...]
> +    - cron:  '* */6 * * *'
> +
> +jobs:
> +  sync-branch:
> +    if: github.repository == 'NixOS/nixpkgs'
> +    runs-on: ubuntu-latest
> +    steps:
> +      - uses: actions/checkout@master

```suggestion
      - uses: actions/checkout@v2
```
Upstream seems to recommend pinning this in their examples. https://github.com/actions/checkout
