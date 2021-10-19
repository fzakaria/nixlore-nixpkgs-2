From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Common lisp update
Date: Tue, 19 Oct 2021 13:50:41 +0000
Message-ID: <142209.rc731888758@nixpkgs.nixlore.dev>
In-Reply-To: <142209.rc731859349@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev> <142209.rc731859349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209#discussion_r731888758
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
> @@ -205,5 +205,47 @@ let lispPackages = rec {
> [...]
>    };
> +
> +  mgl = buildLispPackage rec {
> +    baseName = "mgl";
> +    version = "2021-10-07";
> +    description = "MGL is a machine learning library for backpropagation neural networks, boltzmann machines, gaussian processes and more";
> +    deps = with pkgs.lispPackages; [
> +      alexandria closer-mop array-operations lla cl-reexport mgl-mat mgl-pax

Should be: `mgl-pax` is in Quicklisp and I included it in `quicklisp-to-nix-systems.txt`.
