From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sun, 17 Mar 2024 11:53:37 +0000
Message-ID: <178717.rc1527486093@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1527359777@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1527359777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1527486093
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -625,18 +625,29 @@ rec {
> [...]
> +      exportReferencesGraph.graph = lib.pipe paths [
> +        # Filter out common exceptions
> +        (lib.filter (p: p != null && p != ""))
> +        # String interpolation
> +        (map (p: "${p}"))
> +        # Sort paths to avoid unnecessary rebuild
> +        (lib.sort lib.lessThan)
> +      ];

We could move the whole list processing part to the following PR if it requires further discussion.
