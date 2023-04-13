From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: 2022-12 -> 2023-03
Date: Thu, 13 Apr 2023 13:40:01 +0000
Message-ID: <224928.rc1165539092@nixpkgs.nixlore.dev>
In-Reply-To: <224928.patch.52eac4e1d5c6@nixpkgs.nixlore.dev>
References: <224928@nixpkgs.nixlore.dev> <224928.patch.52eac4e1d5c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224928#discussion_r1165539092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/build-eclipse.nix b/pkgs/applications/editors/eclipse/build-eclipse.nix
> @@ -54,7 +53,7 @@ stdenv.mkDerivation rec {
>      ln -s $out/eclipse/icon.xpm $out/share/pixmaps/eclipse.xpm
>  
>      # ensure eclipse.ini does not try to use a justj jvm, as those aren't compatible with nix
> -    ${perl}/bin/perl -i -p0e 's|-vm\nplugins/org.eclipse.justj.*/jre/bin\n||' $out/eclipse/eclipse.ini
> +    ${perl}/bin/perl -i -p0e 's|-vm\nplugins/org.eclipse.justj.*/jre/bin.*\n||' $out/eclipse/eclipse.ini

```suggestion
    perl -i -p0e 's|-vm\nplugins/org.eclipse.justj.*/jre/bin.*\n||' $out/eclipse/eclipse.ini
```
this should be in nativeBuildInputs
