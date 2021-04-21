From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Wed, 21 Apr 2021 21:48:38 +0000
Message-ID: <119573.rc617905442@nixpkgs.nixlore.dev>
In-Reply-To: <119573.patch.ff795a714b54@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev> <119573.patch.ff795a714b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#discussion_r617905442
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmart-smartx/default.nix b/pkgs/development/python-modules/pysmart-smartx/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1irl4nlgz3ds3aikraa9928gzn6hz8chfh7jnpmq2q7d2vqbdrjs";
> +  };
> +
> +  propagatedBuildInputs = [ future ];
> +
> +  # tests require contextlib.nested
> +  doCheck = lib.versionOlder python.version "3";

I suppose using `isPy3k` might be more appropriate.
