From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proj: 6.3.1 -> 7.2.1 and related updates
Date: Sun, 11 Apr 2021 20:44:14 +0000
Message-ID: <119168.rc611243664@nixpkgs.nixlore.dev>
In-Reply-To: <119168.patch.fcacfa03dfca@nixpkgs.nixlore.dev>
References: <119168@nixpkgs.nixlore.dev> <119168.patch.fcacfa03dfca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119168#discussion_r611243664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
> @@ -28,17 +30,17 @@ buildPythonPackage rec {
>      export HOME=$(mktemp -d)
>      ${maybeXvfbRun} pytest --pyargs cartopy \
>        -m "not network and not natural_earth" \
> -      -k "not test_nightshade_image and not background_img"
> +      -k "not test_nightshade_image and not background_img and not test_eccentric_globe and not test_ellipse_globe"
>    '';

Please use pytestCheckHook.
