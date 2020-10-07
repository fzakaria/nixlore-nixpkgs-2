From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 11:10:58 +0000
Message-ID: <99465.rc500928062@nixpkgs.nixlore.dev>
In-Reply-To: <99465.patch.a0285a2a5abd@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev> <99465.patch.a0285a2a5abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#discussion_r500928062
X-GitHub-Login: FRidh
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

please don't use this pattern, it does not compose. If Qt has a set of packages, and Python, which `callPackage` to use?
