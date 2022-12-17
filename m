From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Sat, 17 Dec 2022 18:10:50 +0000
Message-ID: <206179.rc1051438179@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1049177658@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1049177658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1051438179
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -92,6 +92,10 @@ rec {
>      # Alternative to listsAsDuplicateKeys, converts list to non-list
>      # listToValue :: [IniAtom] -> IniAtom
>      listToValue ? null,
> +    # Allows atoms directly at the root
> +    globalSection ? false,
> +    # Appended to generated text
> +    extraConfig ? null, # null or string

I'd prefer to keep the `generate` name, so as not to change the "type" of generators.

By keeping things "regular", it can be handled better by code.

I don't foresee any real problems in the most complicated use case I'm aware of, [in flake-parts doc rendering](https://github.com/hercules-ci/flake.parts-website/blob/fa9f76d7168c0ad02abec0fcdbf2ce16d23681d3/render/render-module.nix#L24-L40), but it does illustrate that sticking to the standard is safer.
