From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qogir-theme: 2021-12-25 -> 2022-04-29
Date: Sun, 08 May 2022 19:48:38 +0000
Message-ID: <171132.rc867534586@nixpkgs.nixlore.dev>
In-Reply-To: <171132.patch.1e484c0c5ebe@nixpkgs.nixlore.dev>
References: <171132@nixpkgs.nixlore.dev> <171132.patch.1e484c0c5ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171132#discussion_r867534586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/qogir/default.nix b/pkgs/data/themes/qogir/default.nix
> @@ -38,12 +39,14 @@ stdenv.mkDerivation rec {
> [...]
> -    name= ./install.sh -t all -d $out/share/themes
> +    name= HOME="$TMPDIR" ./install.sh -t all -d $out/share/themes
>      mkdir -p $out/share/doc/${pname}
>      cp -a src/firefox $out/share/doc/${pname}
>      rm $out/share/themes/*/{AUTHORS,COPYING}
>    '';
>  
> +  passthru.updateScript = gitUpdater {inherit pname version; };

```suggestion
  passthru.updateScript = gitUpdater { inherit pname version; };
```
