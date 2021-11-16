From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.databricks-connect. Split into major versions
Date: Tue, 16 Nov 2021 15:37:30 +0000
Message-ID: <146250.rc750400001@nixpkgs.nixlore.dev>
In-Reply-To: <146250.patch.63fc10b78d6d@nixpkgs.nixlore.dev>
References: <146250@nixpkgs.nixlore.dev> <146250.patch.63fc10b78d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146250#discussion_r750400001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
> @@ -1,37 +1,52 @@
> [...]
> +        --replace find_spark_home.py .find_spark_home.py-wrapped
> +    '';
>  
> -  preFixup = ''
> -    substituteInPlace "$out/bin/find-spark-home" \
> -      --replace find_spark_home.py .find_spark_home.py-wrapped
> -  '';
> +    pythonImportsCheck = [ "pyspark" "six" "py4j" ];

This should only check databricks-connect. Checking dependencies is pointless.
