From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mongomock: init at 3.23.0
Date: Tue, 18 Jan 2022 19:44:37 +0000
Message-ID: <155419.rc787095517@nixpkgs.nixlore.dev>
In-Reply-To: <155419.rc786335681@nixpkgs.nixlore.dev>
References: <155419@nixpkgs.nixlore.dev> <155419.rc786335681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155419#discussion_r787095517
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mongomock/default.nix b/pkgs/development/python-modules/mongomock/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1pdh4pj5n6dsaqy98q40wig5y6imfs1p043cgkaaw8f2hxy5x56r";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +    pbr

I haven't found any other reference to pbr except [here](https://github.com/mongomock/mongomock/blob/cabc43a6027c306302bc0457cbd6f6a179fe211c/setup.py#L4)
I'm not familiar with pbr, but looking at the [documentation](https://docs.openstack.org/pbr/latest/user/using.html) it seems, it is mainly (only?) used at build time.
I think its save to put it under `nativeBuildInputs`
