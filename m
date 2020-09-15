From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ipython: 7.17 -> 7.16.1 (downgrade on Python 3.6 for compatibility)
Date: Tue, 15 Sep 2020 20:09:10 +0000
Message-ID: <98024.rc488943367@nixpkgs.nixlore.dev>
In-Reply-To: <98024.patch.c3618b0d9c5c@nixpkgs.nixlore.dev>
References: <98024@nixpkgs.nixlore.dev> <98024.patch.c3618b0d9c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98024#discussion_r488943367
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2908,6 +2908,8 @@ in {
>  
>    ipython = if isPy27 then
>      callPackage ../development/python-modules/ipython/5.nix { }
> +  else if isPy36 then
> +    callPackage ../development/python-modules/ipython/7.16.nix { }

I'd be cautious & thoroughly test this if-elseif-else syntax in Nix. I've had troubles before where it doesn't evaluate as you would expect from other languages.
