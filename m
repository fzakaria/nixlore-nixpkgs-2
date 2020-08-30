From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sun, 30 Aug 2020 00:10:15 +0000
Message-ID: <96638.rc479703022@nixpkgs.nixlore.dev>
In-Reply-To: <96638.rc479689420@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.rc479689420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479703022
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchPypi { inherit pname version sha256; };
> +
> +  sourceRoot = ".";
> +
> +  propagatedBuildInputs = [ py4j six pkgs.jdk ];
> +
> +  doCheck = false;

I noticed it complaining about a missing SPARK_HOME in that console output, do you need to add a dependency on Java Spark?
