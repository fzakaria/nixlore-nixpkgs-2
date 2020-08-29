From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sat, 29 Aug 2020 23:14:13 +0000
Message-ID: <96638.rc479699240@nixpkgs.nixlore.dev>
In-Reply-To: <96638.rc479689420@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.rc479689420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479699240
X-GitHub-Login: kfollesdal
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

Have no take a close look. There are no automatic tests in the package that I can find. 

But after package is installed there is test command `databricks-connect test`, for it to work you have to configure connection to a databricks cluster with `databricks-connect configure`. So user have to run test manually after install. 

Have added a comment about this in nix expression.
