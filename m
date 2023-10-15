From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dynaconf: init at 3.1.11
Date: Sun, 15 Oct 2023 21:59:40 +0000
Message-ID: <214863.rc1359957338@nixpkgs.nixlore.dev>
In-Reply-To: <214863.patch.82e09adcaa98@nixpkgs.nixlore.dev>
References: <214863@nixpkgs.nixlore.dev> <214863.patch.82e09adcaa98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214863#discussion_r1359957338
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    sha256 = "sha256-2c+1D9SnGlQ/0jhF1PWFtiC2/22dPMGCXGFPeyCXyzk=";
> +  };
> +
> +  propagatedBuildInputs =
> +    [setuptools]
> +    ++ lib.optional iniSupport configobj
> +    ++ lib.optional redisSupport redis
> +    ++ lib.optional vaultSupport hvac;

These can go to `passthru.optional-dependencies`, as explained by [the manual](https://nixos.org/manual/nixpkgs/unstable/#python-optional-dependencies). There are also some more optional features in the [setup.py](https://github.com/dynaconf/dynaconf/blob/b113e744617dd75aa6ce1d4d1d793a93abf65edc/setup.py#L74-L83).
