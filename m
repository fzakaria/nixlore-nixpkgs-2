From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-remapper: 1.5.0 -> 2.0.1
Date: Mon, 04 Dec 2023 01:17:10 +0000
Message-ID: <249777.rc1413278916@nixpkgs.nixlore.dev>
In-Reply-To: <249777.rc1413271729@nixpkgs.nixlore.dev>
References: <249777@nixpkgs.nixlore.dev> <249777.rc1413271729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249777#discussion_r1413278916
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -33,21 +33,21 @@
> [...]
> +    hash = "sha256-rwlVGF/cWSv6Bsvhrs6nMDQ8avYT80aasrhWyQv55/A=";
>    };
>  
>    postPatch = ''
>      # fix FHS paths
>      substituteInPlace inputremapper/configs/data.py \
> -      --replace "/usr/share/input-remapper"  "$out/usr/share/input-remapper"
> +      --replace "/usr/share"  "$out/usr/share"

The setup.py in the input-remapper repo ends up placing data there. Could change it, means patching more places.

https://github.com/sezanzeb/input-remapper/blob/8f79c25bd966f2ea0fd60c8928df6773911c49f9/setup.py#L115-L130

*these are absolute paths in setup.py, the way nixpkgs buildPythonApplication builds these results in them going under $out rather than the build failing.
