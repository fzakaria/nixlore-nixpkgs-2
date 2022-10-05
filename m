From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptagon: init at 1.05.00
Date: Wed, 05 Oct 2022 21:40:17 +0000
Message-ID: <194417.rc988377416@nixpkgs.nixlore.dev>
In-Reply-To: <194417.patch.b6409904112c@nixpkgs.nixlore.dev>
References: <194417@nixpkgs.nixlore.dev> <194417.patch.b6409904112c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194417#discussion_r988377416
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/heptagon/default.nix b/pkgs/development/compilers/heptagon/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  postFixup = with ocamlPackages; ''
> +    wrapProgram $out/bin/hepts \
> +      --prefix CAML_LD_LIBRARY_PATH : "${lablgtk}/lib/ocaml/${ocaml.version}/site-lib/lablgtk2"
> +  '';
> +
> +  meta = with lib; {

Nitpick: since the name of the package differs from provided executables, doing something like this
```suggestion
  meta = with lib; {
    mainProgram = "heptc";
```
would allow us to run the package with `nix run nixpkgs#heptagon`. Assuming that the main executable should be `heptc` and not `hepts`. This is just my personal preference, if you think that's not needed, feel free to ignore this comment.
