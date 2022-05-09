From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrmt: init at 1.8, 1.8 -> unstable-04-24
Date: Mon, 09 May 2022 01:30:30 +0000
Message-ID: <163400.rc867575615@nixpkgs.nixlore.dev>
In-Reply-To: <163400.rc867555769@nixpkgs.nixlore.dev>
References: <163400@nixpkgs.nixlore.dev> <163400.rc867555769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163400#discussion_r867575615
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/osrmt/default.nix b/pkgs/applications/science/engineering/osrmt/default.nix
> @@ -0,0 +1,89 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, ant
> +, openjdk8
> +, postgresqlSupport ? false

@SuperSandro2000 

https://github.com/osrmt/osrmt#supported-databases=
> Initially OSRMT doesn't need any additional DB set up after installation - just install and run the application.
> 
> But if you need external storage for the application data you can use one of the following supported DBMS systems:
> 
>     Oracle;
>     MySQL;
>     MS Sql;
>     PostgreSQL. 
>
> Follow 'Create and Install new database' and 'Import database contents' sections steps in [Installation manual] Make sure to update connection.xml from corresponding connection..xml

So external database management systems are optional. For now I just put postgresql in there like that, but ideally there would be a module for enabling and configuring the DBMS.
