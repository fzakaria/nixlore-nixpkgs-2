From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.atsim_potentials: Unbreak package
Date: Thu, 18 Aug 2022 20:56:13 +0000
Message-ID: <186084.rc949594431@nixpkgs.nixlore.dev>
In-Reply-To: <186084.patch.77c71e63291b@nixpkgs.nixlore.dev>
References: <186084@nixpkgs.nixlore.dev> <186084.patch.77c71e63291b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186084#discussion_r949594431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atsim_potentials/default.nix b/pkgs/development/python-modules/atsim_potentials/default.nix
> @@ -1,49 +1,62 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-MwjRVd54qa8uJOi9yRXU+Vrve50ndftJUl+TFZKVzQM=";
>    };
>  
> -  checkInputs = [ pytest ];
> +  postPatch = ''
> +    # Remove conflicting openpyxl dependency version check
> +    sed -i '10d' setup.py

That is very brittle. Please use sed with the package name or better substituteInPlace
