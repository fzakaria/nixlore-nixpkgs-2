From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Tue, 20 Jan 2026 13:18:51 +0000
Message-ID: <157862.rc2708325992@nixpkgs.nixlore.dev>
In-Reply-To: <157862.patch.d5a42c077096@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev> <157862.patch.d5a42c077096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#discussion_r2708325992
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -183,18 +196,102 @@ mkDerivation rec {
> [...]
> +      # on non-NixOS.
> +      for program in $out/bin/*; do
> +        wrapProgram $program \
> +          "''${gappsWrapperArgs[@]}" \
> +          --prefix PATH : ${lib.makeBinPath [ grass ]}
> +      done
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''

Can we extract `fix_binary` function to separate file and reuse it for both latest and ltr package ?
