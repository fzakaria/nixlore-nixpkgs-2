From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 13 Jan 2022 11:09:36 +0000
Message-ID: <152626.rc783858261@nixpkgs.nixlore.dev>
In-Reply-To: <152626.rc776668447@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev> <152626.rc776668447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#discussion_r783858261
X-GitHub-Login: turion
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

I'm not sure about the deprecation messages either. If its ok for you, let's go for a compromise, bump the `cockroachdb` version as you did, but still keep the old version around until the next LTS, and add a deprecation message simply to the package description.
