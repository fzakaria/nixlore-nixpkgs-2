From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: build and include documentation
Date: Wed, 01 Nov 2023 10:36:05 +0000
Message-ID: <260887.rc1378634771@nixpkgs.nixlore.dev>
In-Reply-To: <260887.rc1359945399@nixpkgs.nixlore.dev>
References: <260887@nixpkgs.nixlore.dev> <260887.rc1359945399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1378634771
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -97,12 +98,29 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru.docs = stdenv.mkDerivation {
> +    pname = "gnucash-docs";
> +    inherit (finalAttrs) version;
> +
> +    src = fetchFromGitHub {
> +      owner = "Gnucash";
> +      repo = "gnucash-docs";
> +      rev = finalAttrs.version;

Before:

```
Benchmark 1: nix-instantiate -A gnucash
  Time (mean ± σ):     816.9 ms ±  38.8 ms    [User: 474.6 ms, System: 181.4 ms]
  Range (min … max):   781.2 ms … 885.0 ms    30 runs
```

After:

```
Benchmark 1: nix-instantiate -A gnucash
  Time (mean ± σ):     814.0 ms ±  41.6 ms    [User: 477.8 ms, System: 177.3 ms]
  Range (min … max):   773.8 ms … 893.2 ms    30 runs
```

It seems my data on the performance overhead was either way outdated or something was optimised in the mean time. IIRC it was a lot more significant than this (10-20%).

With the given data, there is no strong opposition from me but rather the question why you'd use it. There is not much point in being able to update the version in all places using overrideAttrs as most changes in version would need changes in various srcs aswell, so you might aswell override the src directly.

A packages' `version` attr is not really part of its "interface" (see https://discourse.nixos.org/t/preferred-method-for-defining-optional-features-in-packages/34565).
