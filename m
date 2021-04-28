From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] editorconfig check: instruct user what to do
Date: Wed, 28 Apr 2021 18:04:20 +0000
Message-ID: <121063.rc622419180@nixpkgs.nixlore.dev>
In-Reply-To: <121063.patch.77215825ded5@nixpkgs.nixlore.dev>
References: <121063@nixpkgs.nixlore.dev> <121063.patch.77215825ded5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121063#discussion_r622419180
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -39,3 +39,8 @@ jobs:
>        if: env.PR_DIFF
>        run: |
>          echo "$PR_DIFF" | xargs editorconfig-checker -disable-indent-size
> +    - if: ${{ failure() }}
> +      run: |
> +        echo "::error :: Hey! It looks like your changes do not respect editorconfig settings. Read https://editorconfig.org/#download to configure your editor."

```suggestion
        echo "::error :: Hey! It looks like your changes don't follow our editorconfig settings. Read https://editorconfig.org/#download to configure your editor so you never see this error again."
```

maybe?
