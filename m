From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Tue, 23 Aug 2022 22:44:39 +0000
Message-ID: <183051.rc953168183@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc950504501@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc950504501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r953168183
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -29,31 +30,23 @@ buildPythonPackage rec {
> [...]
>    # different versions of jaxlib depending on the desired target hardware. The
>    # JAX project ships separate wheels for CPU, GPU, and TPU. Currently only the
>    # CPU wheel is packaged.
>    propagatedBuildInputs = [
>      absl-py
> +    (etils.overrideAttrs (_: {
> +      doInstallCheck = false; # needed to break dependency cycle
> +    }))

Actually, both seem unnecessary as there is no dependency cycle (since the etils tests are disabled). This is removed now; we can address the dependency cycle when enabling the etils tests (see https://github.com/NixOS/nixpkgs/pull/183051#issuecomment-1224954563)
