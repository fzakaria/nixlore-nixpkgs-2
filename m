From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Wed, 05 Jan 2022 20:44:44 +0000
Message-ID: <150286.rc779125055@nixpkgs.nixlore.dev>
In-Reply-To: <150286.patch.ca2311b625c6@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev> <150286.patch.ca2311b625c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#discussion_r779125055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/ltr.nix b/pkgs/applications/gis/qgis/ltr.nix
> @@ -0,0 +1,27 @@
> [...]
> +    buildPythonPath "$pythonInputs"
> +
> +    wrapProgram $out/bin/qgis \
> +      --prefix PATH : $program_PATH \
> +      --set PYTHONPATH $program_PYTHONPATH
> +  '';
> +
> +  meta = qgis-ltr-unwrapped.meta;

```suggestion
  inherit (qgis-ltr-unwrapped) meta;
```
