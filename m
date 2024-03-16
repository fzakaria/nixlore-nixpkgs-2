From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sat, 16 Mar 2024 23:54:52 +0000
Message-ID: <178717.rc1527359777@nixpkgs.nixlore.dev>
In-Reply-To: <178717.patch.e9fd4389d2cc@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.patch.e9fd4389d2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1527359777
X-GitHub-Login: SomeoneSerge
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

How about... we move `lib.sort` into a follow-up PR and merge this one in its simplest form?
