From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonvpn-cli: 2.2.6 -> 3.11.1, protonvpn-cli_2: init at 2.2.11
Date: Thu, 05 May 2022 20:17:51 +0000
Message-ID: <170726.rc866281691@nixpkgs.nixlore.dev>
In-Reply-To: <170726.rc865416445@nixpkgs.nixlore.dev>
References: <170726@nixpkgs.nixlore.dev> <170726.rc865416445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170726#discussion_r866281691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protonvpn-nm-lib/default.nix b/pkgs/development/python-modules/protonvpn-nm-lib/default.nix
> @@ -33,7 +35,14 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    (substituteAll {
> +      src = ./0001-Patching-GIRepository.patch;
> +      networkmanager_path = "${networkmanager}/lib/girepository-1.0";
> +    })
> +  ];
> +
> +  # Tests can't find systemctl and are not able to access DBus

e.g. https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/traefik.nix



> Is it possible to import both without importing the whole `pkgs` to get `systemd` or would it be the best to rename the Python package into something different (although the problem would be fixing the dependent packages, I guess)?

You could just input it as a different name 

`` callPackages ../xxx/xxx { python-systemd = systemd; }``
