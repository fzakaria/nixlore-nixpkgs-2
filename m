From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 27 Apr 2023 10:11:59 +0000
Message-ID: <225513.rc1178937835@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1172365923@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1172365923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1178937835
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

Yeah no problem, I don't think it is a blocker (and I personally don't have a strong feeling about it just thought it might be more coherent).
