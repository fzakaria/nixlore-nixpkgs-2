From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-sql-cli: init at 0.1.4
Date: Thu, 15 Sep 2022 09:47:22 +0000
Message-ID: <189855.rc971774802@nixpkgs.nixlore.dev>
In-Reply-To: <189855.rc969351676@nixpkgs.nixlore.dev>
References: <189855@nixpkgs.nixlore.dev> <189855.rc969351676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189855#discussion_r971774802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -426,6 +426,8 @@ with pkgs;
>  
>    cryptowatch-desktop = callPackage ../applications/finance/cryptowatch { };
>  
> +  databricks-sql-cli = with python3Packages; toPythonApplication databricks-sql-cli;

If this program has only a cli and can't be imported as a python module then it should not go into pythonPackages.

IIRC httpie is only in pythonPackages because the way its plugins system works and it was easier this way.
