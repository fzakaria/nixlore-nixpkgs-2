From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Sat, 25 Jun 2022 20:35:15 +0000
Message-ID: <178813.rc906721813@nixpkgs.nixlore.dev>
In-Reply-To: <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r906721813
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  installPhase = ''
> +    cp -r . $out
> +
> +    rm -f $out/bin/updater
> +
> +    for f in $(find $out/bin/ -type f -executable); do
> +      wrapProgram $i --set JAVA_HOME "${jdk.home}"
> +    done

A small typo:
```suggestion
    for i in $(find $out/bin/ -executable); do
      wrapProgram $i --set JAVA_HOME "${jdk.home}"
    done
```
