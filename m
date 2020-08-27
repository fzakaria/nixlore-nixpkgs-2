From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimg: init at 0.3.0
Date: Thu, 27 Aug 2020 06:06:08 +0000
Message-ID: <95890.rc478162330@nixpkgs.nixlore.dev>
In-Reply-To: <95890.patch.a105fd3820f7@nixpkgs.nixlore.dev>
References: <95890@nixpkgs.nixlore.dev> <95890.patch.a105fd3820f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95890#discussion_r478162330
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4828,6 +4828,10 @@ in
>  
>    kippo = callPackage ../servers/kippo { };
>  
> +  kimg = callPackage ../development/tools/misc/kimg {
> +    asciidoc = asciidoc-full;
> +  };
> +

Any reason to use `imagemagick7` as opposed to `imagemagick7Big`? At any rate, it is better to use `imagemagick` as an argument and then set this attribute to `imagemagick7Big` at the `callPackage` site:

```suggestion
  kimg = callPackage ../development/tools/misc/kimg {
    asciidoc = asciidoc-full;
    imagemagick = imagemagick7Big;
  };
```

This allows users to override the derivation in a more straightforward manner. E.g.

```nix
kimg.override { imagemagick = imagemagick7; }
```

as opposed to:

```nix
kimg.override { imagemagick7Big = imagemagick7; }
```
