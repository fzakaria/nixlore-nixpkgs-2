From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lingua-franca: init with 0.1.0
Date: Fri, 05 Nov 2021 20:33:44 +0000
Message-ID: <144794.rc743961611@nixpkgs.nixlore.dev>
In-Reply-To: <144794.patch.c7f2520b2a2e@nixpkgs.nixlore.dev>
References: <144794@nixpkgs.nixlore.dev> <144794.patch.c7f2520b2a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144794#discussion_r743961611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lingua-franca/default.nix b/pkgs/development/compilers/lingua-franca/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [jdk11_headless];
> +
> +  _JAVA_HOME="${jdk11_headless}/";
> +
> +  postPatch = ''
> +    substituteInPlace bin/lfc --replace 'base=`dirname $(dirname ''${abs_path})`' "base='$out'"
> +    substituteInPlace bin/lfc --replace "run_lfc_with_args" "${jdk11_headless}/bin/java -jar $out/lib/jars/org.lflang.lfc-${version}-SNAPSHOT-all.jar"

```suggestion
    substituteInPlace bin/lfc \
      --replace 'base=`dirname $(dirname ''${abs_path})`' "base='$out'" \
      --replace "run_lfc_with_args" "${jdk11_headless}/bin/java -jar $out/lib/jars/org.lflang.lfc-${version}-SNAPSHOT-all.jar"
```
