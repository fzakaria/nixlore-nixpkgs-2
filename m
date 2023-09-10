From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Sun, 10 Sep 2023 21:51:05 +0000
Message-ID: <250633.rc1320866889@nixpkgs.nixlore.dev>
In-Reply-To: <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1320866889
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -45,14 +48,36 @@ stdenv.mkDerivation rec {
> [...]
>      wrapGAppsHook
> +  ] ++ lib.optionals (!pythonSupport) [
> +    python3
> +  ];
> +
> +  postBuild = lib.optionalString (pythonSupport) ''
> +    make -j$NIX_BUILD_CORES pymodule
> +  '';

horison-eda seems to be quite heavy to compile, and with this change we need to do it three times to cover all configurations.

Is it possible to just build the python bindings and not all of horizon-eda? This might be possible if you add `horizon-eda` built without python support as a build input.
