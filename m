From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 30 Dec 2021 17:13:36 +0000
Message-ID: <152626.rc776808729@nixpkgs.nixlore.dev>
In-Reply-To: <152626.rc776668447@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev> <152626.rc776668447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#discussion_r776808729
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

My thought process here is that the current version (20.1) has already reached EOL. This means there will be no more updates and (according to their release policy) have stopped helping people move to newer versions. With this, I assumed the package was out of date enough that it would be okay to make a major version change while skipping some intermediate versions. I also skipped 20.2 because the maintenance period is already over (2020-11-10) which means there are no more patches for it and they are just helping people move to newer versions (until 2022-05-10).

If it is preferable to go the longer way with version updates, I am more than happy to do that. Though, I should deprecate 20.2 as well because it will no longer receive patches.
