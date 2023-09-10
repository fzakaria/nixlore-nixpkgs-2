From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Sun, 10 Sep 2023 22:01:26 +0000
Message-ID: <250633.rc1320868230@nixpkgs.nixlore.dev>
In-Reply-To: <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1320868230
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -45,14 +48,36 @@ stdenv.mkDerivation rec {
> [...]
> +  postInstall = lib.optionalString (pythonSupport) ''
> +    mkdir -p $out/${python3Packages.python.sitePackages}
> +    cp build/horizon.so $out/${python3Packages.python.sitePackages}
> +  '';
> +
> +  pythonImportsCheck = lib.optionals (pythonSupport) [
> +    "horizon"
>    ];

For this to run you likely have to include `python3Packages.pythonImportsCheckHook` as a native build input. Verify it works by changing it to something erroneous. ;)
