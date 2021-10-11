From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rPackages.R_cache: fix build
Date: Mon, 11 Oct 2021 15:02:19 +0000
Message-ID: <129746.rc726198794@nixpkgs.nixlore.dev>
In-Reply-To: <129746.rc726111046@nixpkgs.nixlore.dev>
References: <129746@nixpkgs.nixlore.dev> <129746.rc726111046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129746#discussion_r726198794
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -640,6 +673,9 @@ let
>      "x12GUI"
>    ];
>  
> +  packagesRequiringHome = [
> +  ];
> +

The attr is used in the default overrides (https://github.com/NixOS/nixpkgs/pull/129746/files/6eeb710d5c8f740b6811ba799a73e6bbdbc4244e#diff-2fac3552d3301dbb811b2a1ac35e8ea9481a14e0ccef08a29c73d0fc9a357a72R239).

It should be populated with some packages momentarily, likely before merging the `r-updates` branch into master. If we remove the attr and that default override now, rebasing `r-updates`, the first commit using the override will have to reintroduce that code. I don't mind either way, but in my opinion it makes as much sense to keep it.
