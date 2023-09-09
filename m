From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cachier: init at 2.2.1
Date: Sat, 09 Sep 2023 21:10:47 +0000
Message-ID: <254252.rc1320654385@nixpkgs.nixlore.dev>
In-Reply-To: <254252.rc1320612488@nixpkgs.nixlore.dev>
References: <254252@nixpkgs.nixlore.dev> <254252.rc1320612488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254252#discussion_r1320654385
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cachier/default.nix b/pkgs/development/python-modules/cachier/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-nm98LT87Z7yErKvIqMp93OEX9TDojqqtItgryHgSQJQ=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools

They depend on it in [setup.py](https://github.com/python-cachier/cachier/blob/master/setup.py#L56) and I assumed it was because of `pkg_resources` or something to that end, but it seems they did it as a security measure. There is no mention of it in the build outputs, so I'm moving it to `pythonRemoveDeps`.
