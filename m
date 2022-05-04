From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonvpn-cli: 2.2.6 -> 3.11.1, protonvpn-cli_2: init at 2.2.11
Date: Wed, 04 May 2022 23:25:09 +0000
Message-ID: <170726.rc865458023@nixpkgs.nixlore.dev>
In-Reply-To: <170726.rc865416445@nixpkgs.nixlore.dev>
References: <170726@nixpkgs.nixlore.dev> <170726.rc865416445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170726#discussion_r865458023
X-GitHub-Login: WolfangAukang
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

Another thing to consider: To enable tests for this package besides the DBus issue, we need the `systemd-python` library (currently named `systemd` on [nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/development/python-modules/systemd/default.nix#L20)) and also the systemd package, because the tests will look for `systemctl` path.

Is it possible to import both without importing the whole `pkgs` to get `systemd` or would it be the best to rename the Python package into something different (although the problem would be fixing the dependent packages, I guess)?
