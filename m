From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jax: init at 0.2.19, jaxlib: init at 0.1.71
Date: Wed, 01 Sep 2021 12:01:39 +0000
Message-ID: <134894.rc700145321@nixpkgs.nixlore.dev>
In-Reply-To: <134894.patch.6f44416cf265@nixpkgs.nixlore.dev>
References: <134894@nixpkgs.nixlore.dev> <134894.patch.6f44416cf265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134894#discussion_r700145321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  # NOTE: Don't run the tests in the expiremental directory as they require flax
> +  # which creates a circular dependency. See https://discourse.nixos.org/t/how-to-nix-ify-python-packages-with-circular-dependencies/14648/2.
> +  # Not a big deal, this is how the JAX docs suggest running the test suite
> +  # anyhow.
> +  pytestFlagsArray = [ "-W ignore::DeprecationWarning" "tests/" ];
> +
> +  meta = with lib; {
> +    description = "Differentiate, compile, and transform Numpy code.";

Descriptions should not have a final dot.
