From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: write changed files to disk
Date: Wed, 01 Dec 2021 08:45:54 +0000
Message-ID: <148099.rc759966586@nixpkgs.nixlore.dev>
In-Reply-To: <148099.patch.c17cba9828df@nixpkgs.nixlore.dev>
References: <148099@nixpkgs.nixlore.dev> <148099.patch.c17cba9828df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148099#discussion_r759966586
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -17,30 +17,26 @@ jobs:
> [...]
>      - name: install editorconfig-checker
>        run: nix-env -iA editorconfig-checker -f '<nixpkgs>'
> -      if: env.PR_DIFF
>      - name: Checking EditorConfig
> -      if: env.PR_DIFF
>        run: |
> -        echo "$PR_DIFF" | xargs editorconfig-checker -disable-indent-size
> +        cat "$HOME/changed_files" | xargs -r editorconfig-checker -disable-indent-size

Ignore if this messes up the output:

```suggestion
        cat "$HOME/changed_files" | xargs -r -P$(nproc) editorconfig-checker -disable-indent-size
```
