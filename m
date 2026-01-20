From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Tue, 20 Jan 2026 13:22:30 +0000
Message-ID: <157862.rc2708339281@nixpkgs.nixlore.dev>
In-Reply-To: <157862.patch.d5a42c077096@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev> <157862.patch.d5a42c077096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#discussion_r2708339281
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
> @@ -183,18 +200,102 @@ mkDerivation rec {
> [...]
> +      done
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +            mkdir -p $out/Applications $out/bin
> +            mv $out/QGIS.app $out/Applications/
> +            ln -s $out/Applications/QGIS.app/Contents/MacOS/QGIS $out/bin/qgis
> +
> +            SHORT_VERSION=$(echo "${version}" | cut -d. -f1,2)

```suggestion
            SHORT_VERSION="${lib.versions.majorMinor version }"
```
