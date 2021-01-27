From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabula-java: Init at 1.04
Date: Wed, 27 Jan 2021 08:57:43 +0000
Message-ID: <110905.rc565131544@nixpkgs.nixlore.dev>
In-Reply-To: <110905.patch.c6aa16f6159e@nixpkgs.nixlore.dev>
References: <110905@nixpkgs.nixlore.dev> <110905.patch.c6aa16f6159e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110905#discussion_r565131544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tabula-java/default.nix b/pkgs/applications/misc/tabula-java/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  installPhase = ''
> +    mkdir -pv $out/share/tabula-java
> +    cp -v $src $out/share/tabula-java/tabula-java.jar
> +
> +    makeWrapper ${jre}/bin/java $out/bin/tabula-java --add-flags "-jar $out/share/tabula-java/tabula-java.jar"
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
