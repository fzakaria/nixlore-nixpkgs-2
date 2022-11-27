From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport-action 0.0.8 -> 0.0.9
Date: Sun, 27 Nov 2022 13:52:15 +0000
Message-ID: <202500.rc1032935668@nixpkgs.nixlore.dev>
In-Reply-To: <202500.patch.4b36b3cd43a9@nixpkgs.nixlore.dev>
References: <202500@nixpkgs.nixlore.dev> <202500.patch.4b36b3cd43a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202500#discussion_r1032935668
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -26,7 +26,7 @@ jobs:
>            fetch-depth: 0
>            ref: ${{ github.event.pull_request.head.sha }}
>        - name: Create backport PRs
> -        uses: zeebe-io/backport-action@v0.0.8
> +        uses: zeebe-io/backport-action@v0.0.9

```suggestion
        uses: zeebe-io/backport-action@2ee900dc92632adf994f8e437b6d16840fd61f58 # tag=v0.0.9
```

How do you feel about pinning the action to the specific commit?

This could help in the situation where the upstream repository of the action is compromised is some ways (especially since the job has some write permissions).
