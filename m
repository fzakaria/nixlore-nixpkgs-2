From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Sun, 02 Jan 2022 13:49:37 +0000
Message-ID: <152733.rc777213069@nixpkgs.nixlore.dev>
In-Reply-To: <152733.patch.073e7d59f48f@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.patch.073e7d59f48f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r777213069
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    gds = gsettings-desktop-schemas;
> +  in ''
> +    export HOME=$TMPDIR
> +    addToSearchPath XDG_DATA_DIRS "${gds}/share/gsettings-schemas/${gds.name}"
> +    addToSearchPath XDG_DATA_DIRS "${gtk3}/share/gsettings-schemas/${gtk3.name}"
> +    addToSearchPath XDG_DATA_DIRS "$out/share/gsettings-schemas/${pname}-${version}"
> +  '' + lib.optionalString (!faacSupport) ''
> +    substituteInPlace  tests/testcases/integration.py --replace \

Extra space.
