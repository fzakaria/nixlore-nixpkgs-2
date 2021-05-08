From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: Init at 2021-06-13
Date: Sat, 08 May 2021 11:22:04 +0000
Message-ID: <121937.rc628738448@nixpkgs.nixlore.dev>
In-Reply-To: <121937.rc627771101@nixpkgs.nixlore.dev>
References: <121937@nixpkgs.nixlore.dev> <121937.rc627771101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121937#discussion_r628738448
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/optparse-bash/default.nix b/pkgs/development/libraries/optparse-bash/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nk412";
> +    repo = pname;
> +    rev = "0dfc5a3344feafc818b1fb051e4bebd195d18893";
> +    sha256 = "sha256-fFDKU4ZQxrDokxwjHpXQaL3XGwdrSPugQSJbXMi6tJY=";
> +  };
> +
> +  propagatedBuildInputs = [ gnused ];

Would `substituteInPlace` be available at run time?

The optparse.build function will be used inside the user's bash script to generate a file to be sourced.

We can also package optparse-bash as a build-support tool and use substituteInPlace instead of sed.
