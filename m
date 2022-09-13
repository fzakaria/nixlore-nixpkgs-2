From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-sql-cli: init at 0.1.4
Date: Tue, 13 Sep 2022 09:05:22 +0000
Message-ID: <189855.rc969351485@nixpkgs.nixlore.dev>
In-Reply-To: <189855.r1105413135@nixpkgs.nixlore.dev>
References: <189855@nixpkgs.nixlore.dev> <189855.r1105413135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189855#discussion_r969351485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-sql-connector/thrift.patch b/pkgs/development/python-modules/databricks-sql-connector/thrift.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -10,7 +10,7 @@ include = ["CHANGELOG.md"]
> +
> + [tool.poetry.dependencies]
> + python = "^3.7.1"
> +-thrift = "^0.13.0"
> ++thrift = ">=0.13.0,<1.0.0"

Please use substituteInPlace because patches easily don't apply when surrounding lines change.
