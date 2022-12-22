From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Thu, 22 Dec 2022 17:50:48 +0000
Message-ID: <206179.rc1055710901@nixpkgs.nixlore.dev>
In-Reply-To: <206179@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1055710901
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -131,8 +141,20 @@ rec {
> [...]
> +        filterSections = keepAttrs: lib.filterAttrs (_: val: lib.isAttrs val == keepAttrs) transformedValue;
> +
> +        genArgs = (removeAttrs args ["globalSection" "listToValue"]);
> +      in
> +        if globalSection then
> +          lib.generators.toINIWithGlobalSection genArgs {
> +            globalSection = filterSections false;
> +            sections = filterSections true;

This is problematic for the same reasons discussed in https://github.com/NixOS/nixpkgs/issues/107491, which ultimately [led](https://github.com/NixOS/nixpkgs/pull/118925) to [`toINIWithGlobalSection`](https://github.com/NixOS/nixpkgs/pull/164088).

`pkgs.formats` should not add its own interface on top of that decision, but rather provide the same interface, which is apparently done in https://github.com/NixOS/nixpkgs/pull/201686.
