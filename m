From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Sun, 04 Sep 2022 13:15:38 +0000
Message-ID: <189318.rc962312700@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc962312048@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc962312048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r962312700
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos.yml b/.github/workflows/manual-nixos.yml
> @@ -29,3 +29,25 @@ jobs:
>            signingKey: '${{ secrets.CACHIX_SIGNING_KEY }}'
>        - name: Building NixOS manual
>          run: NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux
> +      - name: Compare DocBook and MD manuals

currently it's checking that all nixos option docs are `mdDoc` instead of using raw docbook like before. in the future it'll check that both rendering mechanisms are consistent, much like the manual checks already compare that the MD files are consistent with the XML files. neither of those *need* to be done in an action, but an action is the quickest place for either problem to be resolved before they are merged (and they can still be merged regardless if they're important enough)
