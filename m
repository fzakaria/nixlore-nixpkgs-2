From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 07 Feb 2022 20:46:58 +0000
Message-ID: <119942.rc801044378@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r801044378
X-GitHub-Login: lilyball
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

Can we please demonstrate how to use this with `src`? It's common for `src` to use `pname` and/or `version`. It's been a while since I checked but I'm pretty sure most fetchers support `.overrideAttrs` and so I should be able to write something like

```nix
mkDerivation (final: {
  pname = "hello";
  version = "2.3";
  src = fetchFromGitHub {
    owner = "foo";
    repo = final.pname;
    ref = "v${final.version}";
    sha256 = "hash goes here";
  };
})
```

and then subsequently override it like

```nix
hello.overrideAttrs (super: {
  version = "2.4";
  src = super.src.overrideAttrs (_: {
    sha256 = "updated hash";
  });
})
```

(and in the future hopefully we can slap `lib.makeOverridable` in the fetchers so I can override their args instead of the resulting derivation)
