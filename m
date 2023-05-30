From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 30 May 2023 22:04:02 +0000
Message-ID: <234651.rc1210868016@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1210868016
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/builders.chapter.md b/doc/builders/builders.chapter.md
> @@ -0,0 +1,42 @@
> [...]
> +}@args:
> +
> +args // {
> +  inherit
> +    preferLocalBuild
> +    allowSubstitute
> +    ;
> +})

````suggestion
```nix
{ lib, stdenv }:

lib.extendRecursiveBuilder stdenv.mkDerivation [ ] (finalAttrs:

  { preferLocalBuild ? true, allowSubstitute ? false }@args:
    args // { inherit preferLocalBuild allowSubstitute; }

)
````

For the sake of avoiding the example to look scary to inexperienced Nix language users (which are the majority of readers), I propose to collapse lines insignificant to the demonstration.
