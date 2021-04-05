From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaPlugins.rawmouse: init at 1.0.13
Date: Mon, 05 Apr 2021 15:38:21 +0000
Message-ID: <118581.rc607157921@nixpkgs.nixlore.dev>
In-Reply-To: <118581.patch.e3d05e010d1f@nixpkgs.nixlore.dev>
References: <118581@nixpkgs.nixlore.dev> <118581.patch.e3d05e010d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118581#discussion_r607157921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/plugins.nix b/pkgs/applications/misc/cura/plugins.nix
> @@ -32,6 +32,34 @@ let
> [...]
> +        owner = "smartavionics";
> +        repo = pname;
> +        rev = version;
> +        sha256 = "1cj40pgsfcwliz47mkiqjbslkwcm34qb1pajc2mcljgflcnickly";
> +      };
> +
> +      buildPhase = ''
> +        sed 's,/usr/local/lib/libspnav.so,${libspnav}/lib/libspnav.so,' -i RawMouse/config.json

Maybe substituteInPlace is better here so that we notice if the string changes.
