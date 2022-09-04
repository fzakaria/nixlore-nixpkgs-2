From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Sun, 04 Sep 2022 13:57:31 +0000
Message-ID: <189318.rc962318740@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc962312048@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc962312048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r962318740
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos.yml b/.github/workflows/manual-nixos.yml
> @@ -29,3 +29,25 @@ jobs:
>            signingKey: '${{ secrets.CACHIX_SIGNING_KEY }}'
>        - name: Building NixOS manual
>          run: NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux
> +      - name: Compare DocBook and MD manuals

> it checks for consistency of the nixpkgs documentation with the proposed policy ("don't use docbook in nixpkgs"), that seems like a pretty reasonable thing to put in an action.

Yes, this seems fine as it would be something that would be problematic in PRs and would be better resolved in the PR before merge.

> the other check ("docbook manual and md manual render the same") extends that to make sure the two options to produce the manual don't produce wildly different results

This doesn't seem like something a casual contributor should ever need to see.

> is there a better place to put that? a nixos test could also check that, but if it's not a channel blocker it'll be routinely forgotten and thus not very useful.

Could have an action on cron that posts a comment like we have for the merge branches action?
