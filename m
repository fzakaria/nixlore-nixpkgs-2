From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Fri, 23 Dec 2022 15:44:02 +0000
Message-ID: <207188.rc1056430199@nixpkgs.nixlore.dev>
In-Reply-To: <207188.rc1055854876@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.rc1055854876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r1056430199
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rkm-codes/default.nix b/pkgs/development/python-modules/rkm-codes/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  # this has a circular dependency on quantiphy
> +  preBuild = ''
> +    sed -i '/quantiphy/d' ./setup.py
> +  '';
> +
> +  # tests require quantiphy import
> +  doCheck = false;

This is one that was confusing to me - the `rkm-codes` and `quantiphy-eval` packages both are dependencies of `quantiphy` (at least for the tests), but they themselves have `quantiphy` as a dependency. Have you seen other packages like this? If so, how do you handle that within nixpkgs? Attempting to add an imports check here will cause an attempt to import `quantiphy`
