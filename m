From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mesa: 0.8.7 -> 1.1.1
Date: Thu, 01 Dec 2022 08:49:40 +0000
Message-ID: <199113.rc1036837994@nixpkgs.nixlore.dev>
In-Reply-To: <199113.patch.89867128a7b5@nixpkgs.nixlore.dev>
References: <199113@nixpkgs.nixlore.dev> <199113.patch.89867128a7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199113#discussion_r1036837994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mesa/default.nix b/pkgs/development/python-modules/mesa/default.nix
> @@ -13,9 +23,40 @@ buildPythonPackage rec {
> [...]
> +      };
> +    in
> +    ''
> +      mkdir -p mesa/visualization/templates/{,js/}external
> +      cp -R ${bootstrap} mesa/visualization/templates/external/bootstrap-${bootstrap_version}-dist
> +      cp -R ${bootstrap_slider} mesa/visualization/templates/external/bootstrap-slider-${bootstrap_slider_version}
> +      cp ${d3} mesa/visualization/templates/js/external/d3-${d3_version}.min.js
> +      cp ${chartjs} mesa/visualization/templates/js/external/chart-${chartjs_version}.min.js

Can we use symlinks?
