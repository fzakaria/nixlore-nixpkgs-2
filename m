From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.skein: init at 0.8.0
Date: Thu, 28 May 2020 21:42:07 +0000
Message-ID: <89099.rc432140571@nixpkgs.nixlore.dev>
In-Reply-To: <89099.patch.a5bdbb895d9c@nixpkgs.nixlore.dev>
References: <89099@nixpkgs.nixlore.dev> <89099.patch.a5bdbb895d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89099#discussion_r432140571
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      mvn --offline -f java/pom.xml package -Dmaven.repo.local="${skeinRepo}" -Dskein.version=${version} -Dversion=${version}
> +    '';
> +
> +    installPhase = ''
> +      # Making sure skein.jar exists skips the maven build in setup.py
> +      mv java/target/skein-*.jar $out
> +    '';
> +  };

I would move these into separate files:
```suggestion
let
  src = fetchPypi {... };
  skeinRepo = callPackage ./skeinrepo.nix { inherit src; };
  skeinJar = callPackage ./skeinjar.nix { inherit src; };
in
buildPythonPackage rec {
...
```
