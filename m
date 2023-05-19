From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: move to python-modules
Date: Fri, 19 May 2023 18:32:32 +0000
Message-ID: <231252.rc1199261500@nixpkgs.nixlore.dev>
In-Reply-To: <231252.rc1198341864@nixpkgs.nixlore.dev>
References: <231252@nixpkgs.nixlore.dev> <231252.rc1198341864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231252#discussion_r1199261500
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/wrapper.nix b/pkgs/development/python-modules/qtile/wrapper.nix
> @@ -0,0 +1,9 @@
> [...]
> +(python3.withPackages (_: [ python3.pkgs.qtile ])).overrideAttrs (_: {
> +  # otherwise will be exported as "env", this restores `nix search` behavior
> +  name = "${python3.pkgs.qtile.pname}-${python3.pkgs.qtile.version}";
> +  # export underlying qtile package
> +  passthru = { unwrapped = python3.pkgs.qtile; };
> +  # restore original qtile attrs
> +  inherit (python3.pkgs.qtile) pname version meta;
> +})

Thanks, looks much cleaner!
