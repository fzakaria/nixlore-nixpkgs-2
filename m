From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonvpn-cli: 2.2.6 -> 3.11.1, protonvpn-cli_2: init at 2.2.11
Date: Fri, 06 May 2022 21:16:32 +0000
Message-ID: <170726.rc867221187@nixpkgs.nixlore.dev>
In-Reply-To: <170726.patch.e2942bccba61@nixpkgs.nixlore.dev>
References: <170726@nixpkgs.nixlore.dev> <170726.patch.e2942bccba61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170726#discussion_r867221187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protonvpn-nm-lib/default.nix b/pkgs/development/python-modules/protonvpn-nm-lib/default.nix
> @@ -33,7 +35,15 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    (substituteAll {
> +      src = ./0001-Patching-GIRepository.patch;
> +      networkmanager_path = "${networkmanager}/lib/girepository-1.0";
> +    })
> +  ];
> +
> +  # Checks cannot be run through the sandbox

```suggestion
  # Checks cannot be run in the sandbox
```
