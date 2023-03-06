From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: sparklyr environment variables
Date: Mon, 06 Mar 2023 22:53:51 +0000
Message-ID: <219439.rc1127134060@nixpkgs.nixlore.dev>
In-Reply-To: <219439.patch.7939447527bf@nixpkgs.nixlore.dev>
References: <219439@nixpkgs.nixlore.dev> <219439.patch.7939447527bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219439#discussion_r1127134060
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1275,6 +1275,17 @@ let
> [...]
> +    sparklyr = old.sparklyr.overrideAttrs (attrs: {
> +      # Pyspark's spark is full featured and better maintained than pkgs.spark
> +      preConfigure = ''
> +        substituteInPlace R/zzz.R \
> +          --replace ".onLoad <- function(...) {" \
> +            ".onLoad <- function(...) {
> +          Sys.setenv(\"SPARK_HOME\" = Sys.getenv(\"SPARK_HOME\", unset = \"${pkgs.python3Packages.pyspark}/lib/${pkgs.python3Packages.python.libPrefix}/site-packages/pyspark\"))
> +          Sys.setenv(\"JAVA_HOME\" = Sys.getenv(\"JAVA_HOME\", unset = \"${pkgs.openjdk}\"))"

```suggestion
          Sys.setenv(\"JAVA_HOME\" = Sys.getenv(\"JAVA_HOME\", unset = \"${pkgs.jdk}\"))"
```
Sorry for not noticing this earlier, this is more general if openjdk is not specifically required.
