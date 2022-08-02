From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Tue, 02 Aug 2022 11:15:27 +0000
Message-ID: <179963.rc935439625@nixpkgs.nixlore.dev>
In-Reply-To: <179963.rc926777052@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.rc926777052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r935439625
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -51,49 +51,32 @@ let
> [...]
> -      rm -rf $out/bin/linux-armhf
> -      rm -rf $out/bin/linux-musl*
> +    cp -r . $out
>  
> -      for f in $(find $out/bin -type f -executable); do
> -        wrapProgram $f --set JAVA_HOME "${jdk.home}"
> -      done
> +    for f in $(find $out/bin $out/.install4j -type f -executable); do

@SuperSandro2000 I can move everything into `$out/opt/jprofiler` and that makes moving `$out/bin/jporfiler` into `$out/opt/jprofiler/bin/jprofiler`.

I not sure that differences it makes.
