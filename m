From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Tue, 08 Feb 2022 19:35:45 +0000
Message-ID: <119942.rc801991849@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc801044378@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc801044378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r801991849
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -317,6 +317,61 @@ The script will be usually run from the root of the Nixpkgs repository but you s
> [...]
> +
> +```nix
> +mkDerivation (finalAttrs: {
> +  pname = "hello";
> +  withFeature = true;
> +  configureFlags =
> +    lib.optionals finalAttrs.withFeature ["--with-feature"];
> +})

> and in the future hopefully we can slap lib.makeOverridable in the fetchers so I can override their args instead of the resulting derivation

See relevant https://github.com/NixOS/nixpkgs/pull/158018
