From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 26 Apr 2023 13:16:02 +0000
Message-ID: <225513.rc1177864453@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1172365923@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1172365923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1177864453
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
> @@ -0,0 +1,196 @@
> [...]
> +  # entry is augmented with a Nix sha256 hash
> +  augmentedRegistry = callPackage ./registry.nix {};
> +
> +  # Some Julia packages require access to Python. Provide a Nixpkgs version so it
> +  # doesn't try to install its own.
> +  pythonToUse = let
> +    extraPythonPackages = ((callPackage ./extra-python-packages.nix { inherit python3; }).getExtraPythonPackages packageNames);
> +  in (if extraPythonPackages == [] then python3 else python3.withPackages (ps:

I think the tricky part is that the combination of a dependency such as `SymPy`, plus a user-provided custom Python which didn't include the `sympy` Python package, would interact to cause a breakage. Whereas doing either one or the other would work fine.

I still need to look into this though.
