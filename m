From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.osmpythontools: 0.2.8 -> 0.2.9
Date: Thu, 04 Feb 2021 10:05:56 +0000
Message-ID: <111847.rc570097328@nixpkgs.nixlore.dev>
In-Reply-To: <111847.rc570050975@nixpkgs.nixlore.dev>
References: <111847@nixpkgs.nixlore.dev> <111847.rc570050975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111847#discussion_r570097328
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osmpythontools/default.nix b/pkgs/development/python-modules/osmpythontools/default.nix
> @@ -13,14 +13,17 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mocnik-science";
> +    repo = "osm-python-tools";
> +    rev = "v${version}";
> +    sha256 = "1qpj03fgn8rmrg9a9vk7bw32k9hdy15g5p2q3a6q52ykpb78jdz5";
>    };
>  
> +  patches = [ ./remove-test-only-dependencies.patch ];

Not that I know of. And I'm too unsure how test-only dependencies _shoud_ nowadays be declared in Python setuptools-based to file a PR at upstream. (`tests_require` seems to have been deprecated in [setuptools 41.5.0](https://setuptools.readthedocs.io/en/latest/history.html#v41-5-0) (pypa/setuptools#1878) and it's unclear to me what replaces it for setuptools-based projects that do not use tox.)
