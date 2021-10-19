From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Common lisp update
Date: Tue, 19 Oct 2021 13:49:27 +0000
Message-ID: <142209.rc731887472@nixpkgs.nixlore.dev>
In-Reply-To: <142209.rc731858792@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev> <142209.rc731858792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209#discussion_r731887472
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
> @@ -205,5 +205,47 @@ let lispPackages = rec {
> [...]
> +    baseName = "mgl";
> +    version = "2021-10-07";
> +    description = "MGL is a machine learning library for backpropagation neural networks, boltzmann machines, gaussian processes and more";
> +    deps = with pkgs.lispPackages; [
> +      alexandria closer-mop array-operations lla cl-reexport mgl-mat mgl-pax
> +      named-readtables pythonic-string-reader
> +    ];
> +    src = {

Interesting! It seems that my testing has been a bit inadequate and specifically now I see that I missed `mgl`.

I've been using the `shell.nix` from https://gist.github.com/lukego/bac8579e779b1ab048f2c4875a614e60 and loading various systems using `require`. I did actually test loading `mgl`, and it succeeded, but this seems to be a sign of impurity in my Lisp environment somehow finding it outside of the `nix-shell` expression.

Is there any particular approach to testing that works well for these updates, or should I just try to be more careful while doing the same thing?
