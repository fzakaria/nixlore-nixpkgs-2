From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 20 Apr 2023 10:12:06 +0000
Message-ID: <225513.rc1172379132@nixpkgs.nixlore.dev>
In-Reply-To: <225513.patch.36bf6afd42e7@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.patch.36bf6afd42e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1172379132
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/extra-python-packages.nix b/pkgs/development/julia-modules/extra-python-packages.nix
> @@ -0,0 +1,22 @@
> [...]
> +}:
> +
> +# This file contains an extra mapping from Julia packages to the Python packages they depend on.
> +
> +with lib;
> +
> +rec {
> +  packageMapping = {

I don't know whether this is worth the effort, but to me it seems that most packages depending on python packages either use PyCall or PythonCall, where for the first the dependencies can be found by grepping for "pyimport_conda" which is not really elegant.
For the second however there seems to be a https://github.com/stevengj/PythonPlot.jl/blob/5f5a0f296efba6d8440bed2713b6f153df2f5f9d/CondaPkg.toml toml file with the dependencies which might be used. So maybe at somepoint generating this mapping can be automated.
