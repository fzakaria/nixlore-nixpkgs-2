From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Wed, 01 Sep 2021 07:34:11 +0000
Message-ID: <124378.rc699956457@nixpkgs.nixlore.dev>
In-Reply-To: <124378.rc698249547@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev> <124378.rc698249547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#discussion_r699956457
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20827,7 +20827,12 @@ with pkgs;
> [...]
>  
> -  cockroachdb = callPackage ../servers/sql/cockroachdb { };
> +  inherit (import ../servers/sql/cockroachdb pkgs)
> +    cockroachdb_20_1
> +    cockroachdb_20_2
> +    cockroachdb_21_1
> +  ;
> +  cockroachdb = cockroachdb_20_1;

20.1 is still maintained though until November. I don't know whether we should add deprecation warnings _before_ a version gets unmaintained (with the date of the removal), or _after_. I think _before_ is nicer.
