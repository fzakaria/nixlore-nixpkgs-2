From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sfepy: 2019.4 -> 2020.4
Date: Sun, 28 Feb 2021 20:00:06 +0000
Message-ID: <114501.rc584352219@nixpkgs.nixlore.dev>
In-Reply-To: <114501.rc584092237@nixpkgs.nixlore.dev>
References: <114501@nixpkgs.nixlore.dev> <114501.rc584092237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114501#discussion_r584352219
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7229,7 +7231,7 @@ in {
>  
>    sexpdata = callPackage ../development/python-modules/sexpdata { };
>  
> -  sfepy = callPackage ../development/python-modules/sfepy { };
> +  sfepy = disabledIf (!pythonAtLeast "3.8") (callPackage ../development/python-modules/sfepy { });

Done. Makes more sense to keep the logic in `default.nix`.
