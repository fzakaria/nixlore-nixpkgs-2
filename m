From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: 2022-12 -> 2023-03
Date: Sun, 16 Apr 2023 18:28:39 +0000
Message-ID: <224928.rc1167994310@nixpkgs.nixlore.dev>
In-Reply-To: <224928.rc1165539092@nixpkgs.nixlore.dev>
References: <224928@nixpkgs.nixlore.dev> <224928.rc1165539092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224928#discussion_r1167994310
X-GitHub-Login: jerith666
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

remove `${perl}/bin/` and added `perl` to `nativeBuildInputs`.
