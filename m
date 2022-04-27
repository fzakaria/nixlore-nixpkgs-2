From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kabeljau:_1.1.0_=E2=86=92_1.2.0?=
Date: Wed, 27 Apr 2022 18:05:18 +0000
Message-ID: <170652.rc860107142@nixpkgs.nixlore.dev>
In-Reply-To: <170652.patch.de723476272b@nixpkgs.nixlore.dev>
References: <170652@nixpkgs.nixlore.dev> <170652.patch.de723476272b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170652#discussion_r860107142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/kabeljau/default.nix b/pkgs/games/kabeljau/default.nix
> @@ -1,27 +1,28 @@
> [...]
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  # Inkscape is needed in a just recipe where it is used to export the SVG icon to several different sized PNGs.
> +  nativeBuildInputs = [ just inkscape makeWrapper ];
>    postPatch = ''
>      patchShebangs --host ${pname}
> +    substituteInPlace ./justfile --replace " /bin" " $out/bin"
> +    substituteInPlace ./justfile --replace " /usr" " $out"

```suggestion
    substituteInPlace ./justfile \
      --replace " /bin" " $out/bin" \
      --replace " /usr" " $out"
```
