From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Mon, 18 Mar 2024 00:41:39 +0000
Message-ID: <178717.rc1527659436@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1527358796@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1527358796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1527659436
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -625,18 +625,29 @@ rec {
> [...]
> -      touch $out
> -      while read path; do
> -        echo $path >> $out
> -        read dummy
> -        read nrRefs
> -        for ((i = 0; i < nrRefs; i++)); do read ref; done
> -      done < graph
> +      jq -r ".graph | sort_by(.path) | .[].path" "$NIX_ATTRS_JSON_FILE" > "$out"

Now it's `jq -r ".graph | map(.path) | sort | .[]"`
