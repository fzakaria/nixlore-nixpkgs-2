From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 22:04:40 +0000
Message-ID: <240433.rc1248312517@nixpkgs.nixlore.dev>
In-Reply-To: <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248312517
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1,10 +1,34 @@
> [...]
> +#
> +# There are two more goals worth calling out explicitly:
> +# 1. The standard environment should build successfully with sandboxing enabled on Darwin. It is
> +#    fine if a package requires a `sandboxProfile` to build, but it should not be necessary to
> +#    disable the sandbox to build the stdenv successfully; and
> +# 2. The output should depend weakly on the bootstrap tools. Historically, Darwin required updating
> +#    the bootstrap tools prior to updating the version of LLVM used in the standard environment.
> +#    By not depending on a specific version, the LLVM used on Darwin can be updated simply by

That would be amazing. Thank you!
