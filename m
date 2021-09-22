From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add updateScript
Date: Wed, 22 Sep 2021 02:12:14 +0000
Message-ID: <138817.rc713539128@nixpkgs.nixlore.dev>
In-Reply-To: <138817.patch.000ae6712876@nixpkgs.nixlore.dev>
References: <138817@nixpkgs.nixlore.dev> <138817.patch.000ae6712876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138817#discussion_r713539128
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/update.sh b/pkgs/applications/networking/cluster/k3s/update.sh
> @@ -0,0 +1,59 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnugrep gnused jq
> +
> +set -eou pipefail

This works, but it feels like it shouldn't.
To just set pipefail, it's `set -o pipefail`, so I expect in the short form the `o` has to be last, right before pipefail.
I ran this locally, and the invocation here does work, but I think `set -euo pipefail` or `set -eu -o pipefail` is clearer.

A quick `rg 'set.*pipefail'` in `nixpkgs` shows that both those forms are in use in nixpkgs too, among others.
