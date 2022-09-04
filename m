From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Sun, 04 Sep 2022 12:41:25 +0000
Message-ID: <189318.rc962307642@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc962282999@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc962282999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r962307642
X-GitHub-Login: pennae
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

> Could you add explanatory messages to these commands when they fail?

the first cannot fail unless the CI machine breaks, the second produces diagnostics as part of its output. added a little informational message to the last one.

> Would a failure in the last command only be caused by a programming error in the python script?

currently it cannot fail at all (if anyting fails, it'll be the second nix-build). in a speculative future it could fail if the MD renderer produces a different output for any reason at all, even for stylistic choices. we might not be able to match the docbook-produced manual exactly, in which case the comparison would either have to be modified or maybe even removed again.
