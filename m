From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bedops: init 2.4.39
Date: Wed, 13 Jan 2021 01:56:23 +0000
Message-ID: <108433.rc556212991@nixpkgs.nixlore.dev>
In-Reply-To: <108433.rc556198302@nixpkgs.nixlore.dev>
References: <108433@nixpkgs.nixlore.dev> <108433.rc556198302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108433#discussion_r556212991
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bedops/default.nix b/pkgs/applications/science/biology/bedops/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    # Don't force static
> +    for f in */*/*/*/Makefile ; do
> +      substituteInPlace $f --replace '-static' ""
> +    done
> +  '';
> +
> +  makeFlags = [ "BINDIR=$(out)/bin" ];

That string is seems to be interpreted by make not bash, and in make `$(varname)` is the syntax for accessing environment variables. I was also expecting bash to parse the string and initially tried `$out`.
