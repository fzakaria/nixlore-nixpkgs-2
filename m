From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxdomain: init at 1.0.1
Date: Wed, 28 Oct 2020 04:18:34 +0000
Message-ID: <101669.rc513171089@nixpkgs.nixlore.dev>
In-Reply-To: <101669.patch.c7f2086af5f8@nixpkgs.nixlore.dev>
References: <101669@nixpkgs.nixlore.dev> <101669.patch.c7f2086af5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101669#discussion_r513171089
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5902,6 +5902,8 @@ in
>  
>    nwdiag = with python3Packages; toPythonApplication nwdiag;
>  
> +  nxdomain = python3.pkgs.callPackage ../tools/networking/nxdomain { };

Ok, now that you have an executable, I think the typical pattern is to do `nxdomain = with python3Packages; toPythonApplication nxdomain;` and call nxdomain from `pkgs/top-level/python-packages.nix`
