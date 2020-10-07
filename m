From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 13:12:03 +0000
Message-ID: <99465.rc500999712@nixpkgs.nixlore.dev>
In-Reply-To: <99465.rc500928062@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev> <99465.rc500928062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#discussion_r500999712
X-GitHub-Login: doronbehar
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

> Always use the `callPackage` from the set you are in.

@FRidh I'm afraid that's a hard requirement to comply to. To my view it contradicts a different requirements that you (`pythonPackages`' maintainers) also have - which is "don't put python applications in `pkgs/top-level/python-modules/` and `pkgs/top-level/python-packages.nix`".
