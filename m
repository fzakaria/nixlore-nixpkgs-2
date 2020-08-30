From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sun, 30 Aug 2020 00:21:34 +0000
Message-ID: <96638.rc479703705@nixpkgs.nixlore.dev>
In-Reply-To: <96638.patch.2422a8d76383@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.patch.2422a8d76383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479703705
X-GitHub-Login: jonringer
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

this will only be available during buildtime, if you need it during runtime please do:
```
  makeWrapperArgs = [ "--set JAVA_HOME ${pkgs.jdk}/lib/openjdk" ];
```

This will wrap the entrypoint (`databricks-connect` in this case) with JAVA_HOME. If you need this to be set while using as a python package, then you need to patch the source. However, patching is this case would probably be in violation of the license
