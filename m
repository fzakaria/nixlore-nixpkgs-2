From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sun, 30 Aug 2020 16:01:43 +0000
Message-ID: <96638.rc479786570@nixpkgs.nixlore.dev>
In-Reply-To: <96638.rc479703773@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.rc479703773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479786570
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -653,6 +653,8 @@ in {
>  
>    databricks-cli = callPackage ../development/python-modules/databricks-cli { };
>  
> +  databricks-connect = callPackage ../development/python-modules/databricks-connect { };

and the reasoning behind it is that someone could add ` python3Packages.jdk`, and then `callPackage` will bring in that package, rather than the intended `pkgs.openjdk` or what was menat to be referenced.
