From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frink: 2023-01-31 -> 2023-05-22
Date: Fri, 26 May 2023 17:37:47 +0000
Message-ID: <234221.rc1207127701@nixpkgs.nixlore.dev>
In-Reply-To: <234221.patch.b6d13a0d7fce@nixpkgs.nixlore.dev>
References: <234221@nixpkgs.nixlore.dev> <234221.patch.b6d13a0d7fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234221#discussion_r1207127701
X-GitHub-Login: wegank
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

```suggestion
    java -classpath "$out/lib/frink.jar" frink.gui.FrinkStarter -e 'joinln[lexicalSort[units[]]]' > $out/lib/unitnames.txt
```

With `jdk` put in `nativeBuildInputs` additionally.
