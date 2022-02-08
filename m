From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gforth: 0.7.3 -> 0.7.9_20211111
Date: Tue, 08 Feb 2022 01:39:47 +0000
Message-ID: <146234.rc801199236@nixpkgs.nixlore.dev>
In-Reply-To: <146234.rc780725204@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev> <146234.rc780725204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234#discussion_r801199236
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
> @@ -1,19 +1,40 @@
> [...]
> +  sha256 = "sha256-KwYPMWdsL9o8SVcNdENMs4C9ioFBEfyVMqe5bgIrfzs=";
> +  ## FIXME build https://github.com/GeraldWodni/swig with gforth, then rebuild
> +  #### This will get rid of the configuration warning
> +  # swigf = swig.overrideDerivation (old: {
> +  #   configureFlags = old.configureFlags ++ [
> +  #     "--enable-forth"
> +  #   ];
> +  # });

gforth wants to build against a swig3 fork

I went ahead and added that
