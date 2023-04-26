From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 26 Apr 2023 14:48:29 +0000
Message-ID: <225513.rc1177995366@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1172365923@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1172365923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1177995366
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

Yes it would fail, what I am trying to say is that I think it might be reasonable.
If I put a wrong dependency via an override most packages will fail to build so I am not sure why this would be handled any different here.
This is not to say that having the automation is not great.
