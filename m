From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Sun, 04 Sep 2022 09:41:14 +0000
Message-ID: <189318.rc962282999@nixpkgs.nixlore.dev>
In-Reply-To: <189318.patch.ebc3078e2f08@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.patch.ebc3078e2f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r962282999
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos.yml b/.github/workflows/manual-nixos.yml
> @@ -29,3 +29,18 @@ jobs:
> [...]
> +          nix-build \
> +            --option restrict-eval true \
> +            --arg configuration '{ documentation.nixos.options.renderFromMD = true; }'
> +            -o md nixos/release.nix \
> +            -A manual.x86_64-linux
> +          .github/workflows/compare-manuals.sh \
> +            docbook/share/doc/nixos/options.html \
> +            md/share/doc/nixos/options.html

Could you add explanatory messages to these commands when they fail?
That way, the average contributor will know what to do in either of the three circumstances.
Would a failure in the last command only be caused by a programming error in the python script?
