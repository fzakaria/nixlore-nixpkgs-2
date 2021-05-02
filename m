From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] github/workflows/editorconfig: add check for nixpkgs-fmt
Date: Sun, 02 May 2021 13:15:03 +0000
Message-ID: <121508.rc624693281@nixpkgs.nixlore.dev>
In-Reply-To: <121508.rc624692793@nixpkgs.nixlore.dev>
References: <121508@nixpkgs.nixlore.dev> <121508.rc624692793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121508#discussion_r624693281
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -33,14 +33,27 @@ jobs:
> [...]
> +      id: nixpkgs-fmt
> +      continue-on-error: true
> +      if: env.PR_DIFF
> +      run: |
> +        echo "$PR_DIFF" | jq '.' -r | grep '.nix' | xargs -rd '\n' -- nixpkgs-fmt --check
> +    - if: steps.nixpkgs-fmt.outcome == 'failure'
> +      run: |
> +        echo "::error :: Hey! It looks like your changes don't agree with nixpkgs-fmt."

Yeah, probably better
