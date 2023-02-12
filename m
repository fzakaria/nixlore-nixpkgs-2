From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Sun, 12 Feb 2023 22:23:05 +0000
Message-ID: <213896.rc1103886325@nixpkgs.nixlore.dev>
In-Reply-To: <213896.rc1103795481@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev> <213896.rc1103795481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#discussion_r1103886325
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-categories/default.nix b/pkgs/development/libraries/agda/agda-categories/default.nix
> @@ -12,10 +12,10 @@ mkDerivation rec {
> [...]
>  
>    # Remove this once new version of agda-categories is released which
> -  # directly references standard-library-1.7.1
> +  # directly references standard-library-1.7.2
>    postPatch = ''
>      substituteInPlace agda-categories.agda-lib \
> -      --replace 'standard-library-1.7' 'standard-library-1.7.1'
> +      --replace 'standard-library-1.7' 'standard-library-1.7.2'

Ah, I see! Thank you for pointing this out.

In the next force-push, I will upgrade to categories v0.1.7.1a (thereby exhibiting the issue you raised) and fix it by generating Everything.agda ourselves.

The command listed in the Makefile doesn't seem suitable for us, because we are not working in a Git checkout. But the following command, added to postPatch, seems to do its job just fine:

```
find src -name '*.agda' | sed -e 's|^src/[/]*|import |' -e 's|/|.|g' -e 's/.agda//' -e '/import Everything/d' | LC_COLLATE='C' sort > Everything.agda
```

Compilation is still running, I will report once it finishes.
