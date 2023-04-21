From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Fri, 21 Apr 2023 06:18:54 +0000
Message-ID: <225513.rc1173346158@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1172365923@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1172365923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1173346158
X-GitHub-Login: benneti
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

why do you think this is tricky, I think it is rather straight forward to check whether the python provided has an environment and if so do not use the generation logic. However I also don't know what the standard approach here is, so it's up to you to decide.
