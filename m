From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Tue, 12 Sep 2023 19:23:15 +0000
Message-ID: <253711.rc1323465296@nixpkgs.nixlore.dev>
In-Reply-To: <253711.rc1323408064@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.rc1323408064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1323465296
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratarmountcore/default.nix b/pkgs/development/python-modules/ratarmountcore/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "564393eae729a6fba0ed6964dc5a47d1a4aeabedd3b486a6453bb859a4f9c499";
> +  };
> +
> +  propagatedBuildInputs = [ indexed_gzip indexed_bzip2 indexed_zstd fusepy lzmaffi python-xz rapidgzip rarfile ];
> +
> +  pythonImportsCheck = [ "ratarmountcore" ];
> +
> +  doCheck = false; # unclear cause of errors

Both, ratarmountcore and ratarmount have some tests. The tests in ratarmount are definitely nothing to run on a user system. They take an hour and require extra files. It's a simple bash script iterating over many regression tests. Ratarmountcore has some tests that can be run with pytest but some of the tests require test files that are only in the git repository and not distributed to PyPI because they would only be ballast.

I played around a bit and got the rest of the tests for ratarmountcore to work. I'll push the changes.
