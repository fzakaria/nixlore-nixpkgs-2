From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Tue, 27 Jul 2021 13:26:11 +0000
Message-ID: <131271.rc677447382@nixpkgs.nixlore.dev>
In-Reply-To: <131271.rc677438047@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev> <131271.rc677438047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#discussion_r677447382
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2772,6 +2772,8 @@ in {
>  
>    future = callPackage ../development/python-modules/future { };
>  
> +  futures = throw "futures is only available for Python 2";

Downside is this still evaluates `super.futures`.
