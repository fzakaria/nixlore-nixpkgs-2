From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 30 Dec 2021 17:20:29 +0000
Message-ID: <152626.rc776810707@nixpkgs.nixlore.dev>
In-Reply-To: <152626.rc776668447@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev> <152626.rc776668447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#discussion_r776810707
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22076,7 +22076,10 @@ with pkgs;
>  
>    cpustat = callPackage ../os-specific/linux/cpustat { };
>  
> -  cockroachdb = callPackage ../servers/sql/cockroachdb { };
> +  inherit (import ../servers/sql/cockroachdb pkgs)
> +    cockroachdb_20_2 cockroachdb_21_1 cockroachdb_21_2;
> +
> +  cockroachdb = cockroachdb_21_2;

I just realized it is expecting a throw alias and that you cannot use this to also build the package? It has to be one or the other? I would rather find a different way considering 20.2 is not longer receiving patches, but still officially supported. Can we do something in the generic builder that will throw a warning about the version no longer receiving patches?
