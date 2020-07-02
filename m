From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btlejack: init at 2.0.0
Date: Thu, 02 Jul 2020 23:41:54 +0000
Message-ID: <92045.rc449311358@nixpkgs.nixlore.dev>
In-Reply-To: <92045.r442072899@nixpkgs.nixlore.dev>
References: <92045@nixpkgs.nixlore.dev> <92045.r442072899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92045#discussion_r449311358
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/halo/default.nix b/pkgs/development/python-modules/halo/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "179vmz8wdcp84rm5xj50kycbh2darajb4i3lzfb7r7969qbb1bm8";
> +  };
> +
> +  propagatedBuildInputs = [
> +    log-symbols spinners cursor termcolor colorama six
> +  ];
> +
> +  doCheck = false;

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
