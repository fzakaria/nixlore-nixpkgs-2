From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 11:56:30 +0000
Message-ID: <99465.rc500951958@nixpkgs.nixlore.dev>
In-Reply-To: <99465.rc500928062@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev> <99465.rc500928062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#discussion_r500951958
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22656,7 +22656,7 @@ in
>  
>    pianobooster = qt5.callPackage ../applications/audio/pianobooster { };
>  
> -  picard = callPackage ../applications/audio/picard { };
> +  picard = python3Packages.callPackage ../applications/audio/picard { };

> please don't use this pattern, it does not compose. If Qt has a set of packages, and Python, which callPackage to use?
  – @FRidh 

Nothing composes here. You have to be explicit in some cases. With my solution, you have to be explicit in less cases.

The question is not resolved by using `libsForQt5*.callPackage` or `callPackage ({ qt5, ... }: ... )`. Also, you'd have to find and change every package using python and qt again when python is updated to use qt515, which is not necessary if you use `python*Packages.callPackage`.

Somehow, you must prioritize which package set chooses the other package sets.
In general it is more likely that python is overriding qt than qt overriding python. So, the only quick and not completely dirty solution I see is exactly this pattern.
