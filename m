From: "firestack" <firestack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemaspy: 6.1.0 -> dev to fix graphviz
Date: Mon, 19 Sep 2022 01:16:42 +0000
Message-ID: <182277.rc973810694@nixpkgs.nixlore.dev>
In-Reply-To: <182277.patch.30ff3e31460f@nixpkgs.nixlore.dev>
References: <182277@nixpkgs.nixlore.dev> <182277.patch.30ff3e31460f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182277#discussion_r973810694
X-GitHub-Login: firestack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/schemaspy/default.nix b/pkgs/development/tools/database/schemaspy/default.nix
> @@ -1,30 +1,83 @@
> [...]
>    ];
>  
> +  buildPhase = ''
> +    VERSION=${version}
> +    SEMVER_STR=${version}
> +
> +    mvn package --offline -Dmaven.test.skip=true -Dmaven.repo.local=$(cp -dpR ${deps}/.m2 ./ && chmod +w -R .m2 && pwd)/.m2
> +  '';

### nit
feel free to disregard 

---

```
-Dmaven.repo.local=$(cp -dpR ${deps}/.m2 ./ && chmod +w -R .m2 && pwd)/.m2
```
the copying of dependencies feels a little opaque, and I'm curious if there's a better way to represent this.

could the 
```
cp -dpR ${deps}/.m2 ./ && chmod +w -R .m2 && pwd)/.m2
```
 be done in a `configurePhase` or some other [phase](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-phases)?

it'd also be good to do so that invoking `$buildPhase` repeatedly in a dev environment doesn't copy the static dependencies multiple times.

Maybe something like this would work?
```suggestion
  configurePhase = ''
    cp -dpR ${deps}/.m2 ./ &&
    chmod +w -R ./.m2
  '';

  buildPhase = ''
    VERSION=${version}
    SEMVER_STR=${version}

    mvn package --offline -Dmaven.test.skip=true -Dmaven.repo.local=$PWD/.m2
  '';
```
