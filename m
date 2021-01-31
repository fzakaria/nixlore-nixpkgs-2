From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: init at 3.4.0
Date: Sun, 31 Jan 2021 08:39:14 +0000
Message-ID: <111396.rc567389347@nixpkgs.nixlore.dev>
In-Reply-To: <111396.patch.6873dc234128@nixpkgs.nixlore.dev>
References: <111396@nixpkgs.nixlore.dev> <111396.patch.6873dc234128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111396#discussion_r567389347
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ovito/default.nix b/pkgs/applications/graphics/ovito/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    python
> +    qtbase qtsvg qttools qscintilla
> +  ];
> +
> +  meta = with lib; {
> +    description = "Scientific visualization and analysis software for atomistic and particle simulation data";
> +    homepage = https://ovito.org;
> +    license = licenses.gpl3;

The usage of the `gpl3` alias is deprecated. `ovito` seems to be [multi-licensed](https://gitlab.com/stuko/ovito/-/blob/master/LICENSE.txt).

```suggestion
    license = with licenses;  [ gpl3Only mit ];
```
