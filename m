From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: write changed files to disk
Date: Wed, 01 Dec 2021 11:31:03 +0000
Message-ID: <148099.rc760097800@nixpkgs.nixlore.dev>
In-Reply-To: <148099.rc759966586@nixpkgs.nixlore.dev>
References: <148099@nixpkgs.nixlore.dev> <148099.rc759966586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148099#discussion_r760097800
X-GitHub-Login: mohe2015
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

Probably not worth it. On a fully reformatted PR I think that step took 30 seconds and all of it about 45. Don't know though how the output interleaving is handled with that option.
