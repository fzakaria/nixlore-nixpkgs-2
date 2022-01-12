From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Wed, 12 Jan 2022 16:12:15 +0000
Message-ID: <152733.rc783225794@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc782051045@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc782051045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r783225794
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    export XDG_DATA_DIRS=$XDG_DATA_DIRS:${xdgPaths [gtk3 gsettings-desktop-schemas self]}
> +  '' + lib.optionalString (!faacSupport) ''
> +    substituteInPlace tests/testcases/integration.py --replace \
> +      "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
> +      "for encoder in ['fdkaacenc', 'avenc_aac']:"
> +  '';
> +
> +  checkPhase = ''

Gio requires GVfs for non-local schemes (`${gvfs}/lib/gio/modules` in `GIO_EXTRA_MODULES`).
