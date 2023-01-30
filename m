From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 30 Jan 2023 11:13:24 +0000
Message-ID: <210685.rc1090487706@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1089813909@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1089813909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1090487706
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
> @@ -0,0 +1,163 @@
> [...]
> +}:
> +
> +# Build an individual package
> +{ fullPkgName ? "${attrs.pname}-${attrs.version}"
> +
> +, src
> +
> +, dontPatch ? false

I've deleted this as it's not really used. The other phases are disabled with the standard `dontConfigure`, `dontBuild`, ...
