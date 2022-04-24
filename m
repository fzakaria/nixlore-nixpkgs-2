From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Sun, 24 Apr 2022 18:43:40 +0000
Message-ID: <170113.rc857164267@nixpkgs.nixlore.dev>
In-Reply-To: <170113.rc857156062@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.rc857156062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r857164267
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "sha256-L3u5BHS5tARS2aIiQbumADkuzw1Aw4Yuav8H8tRNYNg=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ninja python ];
> +  buildInputs = [ scikit-build ];
> +
> +  doCheck = true;
> +  checkInputs = [ pytest numpy ];

I assume that the pytestCheckHook tries test as normally is done like `pytest tests/` in the root of the repository, but it doesn't find any tests to be done. Nevertheless, that is bound not to work since the pytest is called withing the cmake build. I just put pytest as a checkInput for it to have it available during the tests execution. In fact I have tried to overwrite the checkPhase like this:
```
checkPhase = "pytest tests/"
```
and the same thing happens, it cannot find any tests. When I leave the checkPhase untouched the tests are correctly ran, and everything works.
