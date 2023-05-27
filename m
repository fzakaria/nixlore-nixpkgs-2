From: "fehrenbach" <fehrenbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frink: 2023-01-31 -> 2023-05-22
Date: Sat, 27 May 2023 12:14:18 +0000
Message-ID: <234221.rc1207923391@nixpkgs.nixlore.dev>
In-Reply-To: <234221.patch.b6d13a0d7fce@nixpkgs.nixlore.dev>
References: <234221@nixpkgs.nixlore.dev> <234221.patch.b6d13a0d7fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234221#discussion_r1207923391
X-GitHub-Login: fehrenbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/frink/default.nix b/pkgs/development/tools/frink/default.nix
> @@ -27,9 +27,18 @@ stdenv.mkDerivation rec {
>  
>      cp ${src} $out/lib/frink.jar
>  
> +    # Generate rlwrap helper files.
> +    # See https://frinklang.org/fsp/colorize.fsp?f=listUnits.frink
> +    # and https://frinklang.org/fsp/colorize.fsp?f=listFunctions.frink
> +    ${jdk}/bin/java -classpath "$out/lib/frink.jar" frink.gui.FrinkStarter -e 'joinln[lexicalSort[units[]]]' > $out/lib/unitnames.txt
> +    ${jdk}/bin/java -classpath "$out/lib/frink.jar" frink.gui.FrinkStarter -e 'joinln[map[{|f|

```suggestion
    java -classpath "$out/lib/frink.jar" frink.gui.FrinkStarter -e 'joinln[map[{|f|
```
