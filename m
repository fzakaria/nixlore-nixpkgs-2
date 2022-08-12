From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.asgi-csrf: Enable more tests
Date: Fri, 12 Aug 2022 10:36:51 +0000
Message-ID: <186082.rc944336225@nixpkgs.nixlore.dev>
In-Reply-To: <186082.patch.1fd4618e6186@nixpkgs.nixlore.dev>
References: <186082@nixpkgs.nixlore.dev> <186082.patch.1fd4618e6186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186082#discussion_r944336225
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asgi-lifespan/default.nix b/pkgs/development/python-modules/asgi-lifespan/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postPatch = ''
> +    # Remove coverage tests
> +    sed -i '21,24d' setup.cfg
> +  '';
> +
> +  propagatedBuildInputs = [
> +    sniffio

     install_requires=["sniffio", "async_exit_stack; python_version < '3.7'"],

Either disable the package on 3.7 or provide async_exit_stack.
