From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grab-site: 2.1.16 -> 2.1.19
Date: Mon, 22 Jun 2020 10:27:51 +0000
Message-ID: <91141.rc443463750@nixpkgs.nixlore.dev>
In-Reply-To: <91141.patch.732b3359b11b@nixpkgs.nixlore.dev>
References: <91141@nixpkgs.nixlore.dev> <91141.patch.732b3359b11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91141#discussion_r443463750
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12080,7 +12080,9 @@ in
>  
>    gperftools = callPackage ../development/libraries/gperftools { };
>  
> -  grab-site = callPackage ../tools/backup/grab-site { };
> +  grab-site = callPackage ../tools/backup/grab-site {
> +    python3Packages = python37Packages;

I kind of prefer to pin such things locally in the nix expression, since it has a higher chance of getting noticed and removed there. I don't think we have any guidelines here though, so I won't block on that.
