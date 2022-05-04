From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonvpn-cli: 2.2.6 -> 3.11.1, protonvpn-cli_2: init at 2.2.11
Date: Wed, 04 May 2022 22:13:27 +0000
Message-ID: <170726.rc865427674@nixpkgs.nixlore.dev>
In-Reply-To: <170726.rc865416445@nixpkgs.nixlore.dev>
References: <170726@nixpkgs.nixlore.dev> <170726.rc865416445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170726#discussion_r865427674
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

Do you know an example of a package doing this kind of testing? I don't know where to start
