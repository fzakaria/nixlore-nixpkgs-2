From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/wait-ofborg.yml: double timeout if base branch is staging
Date: Mon, 03 Aug 2020 09:28:04 +0000
Message-ID: <94584.rc464298898@nixpkgs.nixlore.dev>
In-Reply-To: <94584.patch.30f806a87bc1@nixpkgs.nixlore.dev>
References: <94584@nixpkgs.nixlore.dev> <94584.patch.30f806a87bc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94584#discussion_r464298898
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/wait-ofborg.yml b/.github/workflows/wait-ofborg.yml
> @@ -7,9 +7,11 @@ jobs:
>      steps:
>      - name: Wait for ofborg CI
>        run: |
> -        # wait for ~30min...
> +        if [[ "$BASE_BRANCH" == "refs/heads/staging" ]]; then

Please add a comment why this is necessary.
