From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sun, 30 Aug 2020 14:05:45 +0000
Message-ID: <96638.rc479774285@nixpkgs.nixlore.dev>
In-Reply-To: <96638.rc479703705@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.rc479703705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479774285
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  doCheck = false;
> +
> +  preFixup = ''
> +      substituteInPlace "$out/bin/find-spark-home" \
> +      --replace find_spark_home.py .find_spark_home.py-wrapped
> +  '';
> +
> +  JAVA_HOME = "${pkgs.jdk}/lib/openjdk";

Figured out that JAVA_HOME is set by jdk. So I removed env set of JAVA_HOME.
